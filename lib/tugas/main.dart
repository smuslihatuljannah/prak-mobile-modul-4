import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: MusicPlayerScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MusicPlayerScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Pemutar Musik",
          style: TextStyle(fontSize: 20),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        color: Colors.black54, 
        child: Row(
          children: [
            Expanded( 
              child: Icon(Icons.shuffle, color: Colors.white),
            ),
            Expanded(
              child: Icon(Icons.skip_previous, color: Colors.white),
            ),
            Flexible( 
              flex: 2,
              fit: FlexFit.tight,
              child: Icon(
                Icons.play_circle_fill,
                color: Colors.white,
                size: 50,
              ),
            ),
            Expanded( 
              child: Icon(Icons.skip_next, color: Colors.white),
            ),
            Expanded( 
              child: Icon(Icons.repeat, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
