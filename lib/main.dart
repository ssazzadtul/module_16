import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CourseScreen(),
    );
  }
}

class CourseScreen extends StatelessWidget {
  final List<Map<String, String>> courses = [
    {
      "title": "Full Stack Web Development with JavaScript (MERN)",
      "batch": "ব্যাচ ১১",
      "classes": "৮৭ টি ক্লাস",
      "days": "৩ দিন বাকি",
      "image": "assets/download python.png"
    },
    {
      "title": "Full Stack Web Development with Python, Django & React",
      "batch": "ব্যাচ ৯",
      "classes": "৮৮ টি ক্লাস",
      "days": "৪০ দিন বাকি",
      "image": "assets/download python.png"
    },
    {
      "title": "Full Stack Web Development with ASP.Net Core",
      "batch": "ব্যাচ ৭",
      "classes": "৯৯ টি ক্লাস",
      "days": "২০ দিন বাকি",
      "image": "assets/download python.png"
    },
    {
      "title": "SQA: Manual & Automated Testing",
      "batch": "ব্যাচ ১৩",
      "classes": "৬৮ টি ক্লাস",
      "days": "৪৩ দিন বাকি",
      "image": "assets/download python.png"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Courses"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.75,
          ),
          itemCount: courses.length,
          itemBuilder: (context, index) {
            return CourseCard(course: courses[index]);
          },
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final Map<String, String> course;

  CourseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
              image: DecorationImage(
                image: AssetImage(course["image"]!),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(course["batch"]!,
                        style: TextStyle(fontSize: 12)),
                    Text(course["classes"]!,
                        style: TextStyle(fontSize: 12)),
                    Text(course["days"]!,
                        style: TextStyle(fontSize: 12)),
                  ],
                ),

                SizedBox(height: 10),

                Text(
                  course["title"]!,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text("বিস্তারিত দেখি →"),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
