import 'package:flutter/material.dart';

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  final _fromKey = GlobalKey<FormState>();
  final _stdidController = TextEditingController();
  final _nameController = TextEditingController();
  final _branchController = TextEditingController();
  String? _faculty = "คณะวิทยาศาสตร์และนวัตกรรมดิจิทัล";
  String? _selectedYear = 'ปี 1';
  final Map<String, bool> _selectedItems = {
    'อ.กฤษณ์ ทองขุนดำ': false,
    'ผู้ช่วยศาสตราจารย์ ดร.วิสิทธิ์ บุญชุม': false,
    'อ.ดร.ณภัทร แก้วภิบาล': false,
    'อ.ดร.คณิดา สินใหม': false,
    'อ.อาจารี นาโค': false,
    'อ.ดร.สุวิมล จุงจิตร์': false,
  };

  void _handleYearChange(String? value) {
    setState(() {
      _selectedYear = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("แบบฟอร์มนิสิต"), centerTitle: true),
      body: Form(
        key: _fromKey,
        child: ListView(
          children: [
            Text("รหัสนิสิต"),
            TextFormField(
              controller: _stdidController,
              decoration: InputDecoration(
                hintText: 'กรอกรหัสนิสิต',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value!.trim().isEmpty) {
                  return "กรอกรหัสนิสิต";
                }
                return null;
              },
            ),
            Text("ชื่อ-สกุล"),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: 'ชื่อ-สกุล',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value!.trim().isEmpty) {
                  return "มึงลืมกรอกชื่อ";
                }
                return null;
              },
            ),
            Text("คณะ"),
            DropdownButtonFormField<String>(
              value: _faculty,
              items:
                  [
                    "คณะวิทยาศาสตร์และนวัตกรรมดิจิทัล",
                    "คณะวิทยาการสุขภาพและการกีฬา",
                    "คณะเทคโนโลยีและการพัฒนาชุมชน",
                    "คณะวิศวกรรมศาสตร์",
                    "คณะพยาบาลศาสตร์",
                    "คณะนิติศาสตร์",
                    "คณะอุตสาหกรรมเกษตรและชีวภาพ",
                    "คณะศึกษาศาสตร์",
                    "คณะสหวิทยาการและการประกอบการ",
                    "คณะสหเวชศาสตร์",
                  ].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
              onChanged: (newValue) {
                _faculty = newValue;
              },
              decoration: InputDecoration(
                hintText: 'เลือกคณะ',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'เลือกคณะ';
                }
                return null;
              },
            ),
            Text("สาขาวิชา"),
            TextFormField(
              controller: _branchController,
              decoration: InputDecoration(
                hintText: 'กรอกสาขาวิชา',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value!.trim().isEmpty) {
                  return "กรอกสาขา";
                }
                return null;
              },
            ),
            Text("ชั้นปี"),
            RadioListTile<String>(
              title: Text('ปี 1'),
              value: 'ปี 1',
              groupValue: _selectedYear,
              onChanged: _handleYearChange,
            ),
            RadioListTile<String>(
              title: Text('ปี 2'),
              value: 'ปี 2',
              groupValue: _selectedYear,
              onChanged: _handleYearChange,
            ),
            RadioListTile<String>(
              title: Text('ปี 3'),
              value: 'ปี 3',
              groupValue: _selectedYear,
              onChanged: _handleYearChange,
            ),
            RadioListTile<String>(
              title: Text('ปี 4'),
              value: 'ปี 4',
              groupValue: _selectedYear,
              onChanged: _handleYearChange,
            ),
            Text("อาจารย์ที่ปรึกษา"),
            ..._selectedItems.keys.map((item) {
              return CheckboxListTile(
                title: Text(item),
                value: _selectedItems[item],
                onChanged: (bool? value) {
                  setState(() {
                    _selectedItems[item] = value!;
                  });
                },
              );
            }).toList(),
            ElevatedButton(
              onPressed: () {
                if (_fromKey.currentState!.validate()) {
                  String stdid = _stdidController.text.trim();
                  String name = _nameController.text.trim();
                  String faculty = _faculty ?? "";
                  String branch = _branchController.text.trim();
                  String year = _selectedYear ?? "";
                  String selectedTeachers = _selectedItems.entries
                      .where((e) => e.value)
                      .map((e) => "• ${e.key}")
                      .join('\n');
                  String result =
                      "รหัสนิสิต: $stdid\n"
                      "ชื่อ-นามสกุล: $name\n"
                      "คณะ : $faculty\n"
                      "สาขาวิชา : $branch\n"
                      "ชั้นปี : $year\n"
                      "อาจารย์ที่ปรึกษา :\n$selectedTeachers";
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("ข้อมูลที่กรอก"),
                      content: Text(result),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text("ปิดครับ"),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: Text("สับมิต"),
            ),
          ],
        ),
      ),
    );
  }
}






