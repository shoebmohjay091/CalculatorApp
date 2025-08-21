import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String userInput = "";
  String result = "0";

  /// Handle button click logic
  int _factorial(int n) {
    if (n < 0) return 1;
    if (n == 0 || n == 1) return 1;
    return n * _factorial(n - 1);
  }

  String _replaceFactorials(String input) {
    // Replace all instances of number! with the computed factorial
    final regex = RegExp(r'(\d+)!');
    return input.replaceAllMapped(regex, (match) {
      final num = int.tryParse(match.group(1)!);
      if (num == null) return match.group(0)!;
      return _factorial(num).toString();
    });
  }

  void _onButtonClick(String value) {
    setState(() {
      if (value == "C") {
        userInput = "";
        result = "0";
      } else if (value == "⌫") {
        userInput = userInput.isNotEmpty
            ? userInput.substring(0, userInput.length - 1)
            : "";
      } else if (value == "=") {
        try {
          String finalInput = userInput
              .replaceAll("×", "*")
              .replaceAll("÷", "/");
          finalInput = finalInput.replaceAll("√", "sqrt");
          finalInput = _replaceFactorials(finalInput);
          Parser p = Parser();
          Expression exp = p.parse(finalInput);
          ContextModel cm = ContextModel();
          result = exp.evaluate(EvaluationType.REAL, cm).toString();
        } catch (e) {
          result = "Error";
        }
      } else if (value == "x²") {
        if (userInput.isNotEmpty && RegExp(r'[0-9)]$').hasMatch(userInput)) {
          userInput += "^2";
        }
      } else if (value == "√") {
        userInput += "sqrt(";
      } else if (value == "^") {
        if (userInput.isNotEmpty && RegExp(r'[0-9)]$').hasMatch(userInput)) {
          userInput += "^";
        }
      } else if (value == "x!") {
        if (userInput.isNotEmpty && RegExp(r'[0-9)]$').hasMatch(userInput)) {
          userInput += "!";
        }
      } else {
        userInput += value;
      }
    });
  }

  /// Reusable button widget (modern look)
  Widget _buildButton(String text, {Color? color, Color? textColor}) {
    final bool isOperator = [
      "+",
      "-",
      "×",
      "÷",
      "=",
      "%",
      "⌫",
      "√",
      "x²",
      "^",
      ".",
    ].contains(text);
    final bool isEquals = text == "=";
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Material(
          color:
              color ??
              (isOperator
                  ? Colors.deepPurple[400]
                  : Colors.white.withOpacity(0.12)),
          elevation: isEquals ? 8 : 4,
          borderRadius: BorderRadius.circular(40),
          child: InkWell(
            borderRadius: BorderRadius.circular(40),
            onTap: () => _onButtonClick(text),
            child: Container(
              height: 64,
              alignment: Alignment.center,
              child: Text(
                text,
                style: TextStyle(
                  fontSize: isEquals ? 30 : 24,
                  fontWeight: isEquals ? FontWeight.bold : FontWeight.w600,
                  color:
                      textColor ?? (isOperator ? Colors.white : Colors.white),
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF232526), Color(0xFF414345), Color(0xFF232526)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Display with glassmorphism effect
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 18,
                  ),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white24, width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(24),
                    alignment: Alignment.bottomRight,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          userInput,
                          style: const TextStyle(
                            fontSize: 28,
                            color: Colors.white70,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 1.1,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          result,
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.2,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Buttons Grid (no Expanded, just padding and column)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6.0,
                  vertical: 8.0,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        _buildButton("C", color: Colors.redAccent),
                        _buildButton("⌫", color: Colors.orangeAccent),
                        _buildButton("%", color: Colors.orangeAccent),
                        _buildButton("÷", color: Colors.deepPurple),
                      ],
                    ),
                    Row(
                      children: [
                        _buildButton("7"),
                        _buildButton("8"),
                        _buildButton("9"),
                        _buildButton("×", color: Colors.deepPurple),
                      ],
                    ),
                    Row(
                      children: [
                        _buildButton("4"),
                        _buildButton("5"),
                        _buildButton("6"),
                        _buildButton("-", color: Colors.deepPurple),
                      ],
                    ),
                    Row(
                      children: [
                        _buildButton("1"),
                        _buildButton("2"),
                        _buildButton("3"),
                        _buildButton("+", color: Colors.deepPurple),
                      ],
                    ),
                    Row(
                      children: [
                        _buildButton("("),
                        _buildButton("0"),
                        _buildButton(")"),
                        _buildButton("=", color: Colors.green),
                      ],
                    ),
                    Row(
                      children: [
                        _buildButton("x!", color: Colors.blueAccent),
                        _buildButton("x²", color: Colors.blueAccent),
                        _buildButton("^", color: Colors.blueAccent),
                        _buildButton("√", color: Colors.blueAccent),
                      ],
                    ),
                    Row(
                      children: [_buildButton(".", color: Colors.orangeAccent)],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
