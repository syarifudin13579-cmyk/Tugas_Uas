import 'package:flutter/material.dart';

void main() {
  runApp(ZiarahApp());
}

class ZiarahApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tuntunan Ziarah',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: FormZiarahPage(),
    );
  }
}

class FormZiarahPage extends StatefulWidget {
  @override
  _FormZiarahPageState createState() => _FormZiarahPageState();
}

class _FormZiarahPageState extends State<FormZiarahPage> {
  final TextEditingController _namaController = TextEditingController();

  void _kirim() {
    if (_namaController.text.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              HasilZiarahPage(nama: _namaController.text),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tuntunan Ziarah'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Masukkan Nama Orang yang Meninggal',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _namaController,
              decoration: InputDecoration(
                labelText: 'Contoh: Ahmad bin Ali',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _kirim,
              child: Text('Kirim'),
            ),
          ],
        ),
      ),
    );
  }
}

class HasilZiarahPage extends StatelessWidget {
  final String nama;

  HasilZiarahPage({required this.nama});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tuntunan Ziarah'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Center(
              child: Column(
                children: [
                  Text(
                    'Ziarah untuk:',
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  Text(
                    nama,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),
            doaJudul('Al -Fatihah'),
            doaArab(
              "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ الرَّحْمَٰنِ الرَّحِيمِ مَالِكِ يَوْمِ الدِّينِ إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَا الضًّالين'   "
            ),
            doaArti(
              'Dengan nama Allah Yang Maha Pengasih, Maha Penyayang. Segala puji bagi Allah, Tuhan semesta alam. Maha Pengasih, Maha Penyayang. Pemilik hari pembalasan. Hanya kepada Engkaulah kami menyembah dan hanya kepada Engkaulah kami mohon pertolongan. Tunjukilah kami jalan yang lurus, (yaitu) jalan orang-orang yang telah Engkau beri nikmat kepada mereka; bukan (jalan) mereka yang dimurkai dan bukan (pula jalan) mereka yang sesat.'
            ),



            SizedBox(height: 20),

            doaJudul('Al-Ikhlas'),
            doaArab(
              'قُلْ هُوَ اللَّهُ أَحَدٌ اللَّهُ الصَّمَدُ لَمْ يَلِدْ وَلَمْ يُولَدْ وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ'
                  ),
            doaArti(
              'Katakanlah (Muhammad), Dialah Allah Yang Maha Esa. Allah tempat meminta segala sesuatu. Dia tidak beranak dan tidak pula diperanakkan. Dan tidak ada sesuatu yang setara dengan-Nya.'
            ),










SizedBox(height: 20),

            doaJudul('Al-Falaq'),
            doaArab(
              'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ مِنْ شَرِّ مَا خَلَقَ وَمِنْ شَرِّ غَاسِقٍ إِذَا وَقَبَ وَمِنْ شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ وَمِنْ شَرِّ حَاسِدٍ إِذَا حَسَدَ'
                  ),
            doaArti(
              'Katakanlah, "Aku berlindung kepada Tuhan (yang memelihara dan menguasai) manusia. Raja manusia. Sembahan manusia, dari kejahatan (bisikan) setan yang biasa bersembunyi, yang membisikkan (kejahatan) ke dalam dada manusia, dari (golongan) jin dan manusia."'
            ),







            SizedBox(height: 20),

            doaJudul('An-Nas'),
            doaArab(
              'قُلْ أَعُوذُ بِرَبِّ النَّاسِ مَلِكِ النَّاسِ إِلَٰهِ النَّاسِ مِنْ شَرِّ الْوَسْوَاسِ الْخَنَّاسِ الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ مِنَ الْجِنَّةِ وَالنَّاسِ'
                  ),
            doaArti(
              'Katakanlah, "Aku berlindung kepada Tuhan (yang memelihara dan menguasai) manusia. Raja manusia. Sembahan manusia, dari kejahatan (bisikan) setan yang biasa bersembunyi, yang membisikkan (kejahatan) ke dalam dada manusia, dari (golongan) jin dan manusia."'
            ),







          SizedBox(height: 20),

            doaJudul('Doa Salam Ziarah'),
            doaArab(
              'السَّلَامُ عَلَيْكُمْ يَا أَهْلَ الْقُبُورِ، يَغْفِرُ اللَّهُ لَنَا وَلَكُمْ، أَنْتُمْ سَلَفُنَا وَنَحْنُ بِالْأَثَرِ'
            ),
            doaArti(
              'Semoga keselamatan tercurah bagi kalian wahai penghuni kubur. Semoga Allah mengampuni kami dan kalian. Kalian telah mendahului kami dan kami akan menyusul.'
            ),

            doaJudul('Doa Ampunan'),
            doaArab(
              'اللَّهُمَّ اغْفِرْ لَهُ وَارْحَمْهُ وَعَافِهِ وَاعْفُ عَنْهُ'
            ),
            doaArti(
              'Ya Allah, ampunilah dia, rahmatilah dia, sejahterakan dia dan maafkanlah kesalahannya.'
            ),

            doaJudul('Doa Dilapangkan Kubur'),
            doaArab(
              'اللَّهُمَّ افْسَحْ لَهُ فِي قَبْرِهِ وَنَوِّرْ لَهُ فِيهِ'
            ),
            doaArti(
              'Ya Allah, lapangkanlah kuburnya dan terangilah kuburnya.'
            ),

            doaJudul('Doa Diterima Amal'),
            doaArab(
              'اللَّهُمَّ تَقَبَّلْ مِنْهُ حَسَنَاتِهِ وَتَجَاوَزْ عَنْ سَيِّئَاتِهِ'
            ),
            doaArti(
              'Ya Allah, terimalah amal kebaikannya dan ampuni kesalahannya.'
            ),

            doaJudul('Doa Untuk Keluarga yang Ditinggalkan'),
            doaArab(
              'اللَّهُمَّ اجْعَلْهُ فِي عِلِّيِّينَ وَاخْلُفْهُ فِي عَقِبِهِ فِي الْغَابِرِينَ'
            ),
            doaArti(
              'Ya Allah, tempatkan dia di derajat yang tinggi dan gantikan kebaikan bagi keluarga yang ditinggalkan.'
            ),
          ],
        ),
      ),
    );
  }
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void showAlIkhlas(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Surat Al-Ikhlas',
            textAlign: TextAlign.center,
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'قُلْ هُوَ اللَّهُ أَحَدٌ\n'
                  'اللَّهُ الصَّمَدُ\n'
                  'لَمْ يَلِدْ وَلَمْ يُولَدْ\n'
                  'وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ\n',
                  style: TextStyle(fontSize: 18),
                ),
                SizedBox(height: 10),
                Text(
                  'Qul huwallāhu aḥad\n'
                  'Allāhuṣ-ṣamad\n'
                  'Lam yalid wa lam yūlad\n'
                  'Wa lam yakul lahū kufuwan aḥad\n',
                  style: TextStyle(fontStyle: FontStyle.italic),
                ),
                SizedBox(height: 10),
                Text(
                  'Artinya:\n'
                  'Katakanlah (Muhammad), Dialah Allah Yang Maha Esa.\n'
                  'Allah tempat meminta segala sesuatu.\n'
                  'Dia tidak beranak dan tidak pula diperanakkan.\n'
                  'Dan tidak ada sesuatu yang setara dengan-Nya.',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Ziarah'),
      ),
      body: const Center(
        child: Text('Tekan tombol chat untuk membaca doa'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showAlIkhlas(context),
        child: const Icon(Icons.chat),
      ),
    );
  }
}


           



  // ===== Widget Helper =====

  Widget doaJudul(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),
    );
  }

  Widget doaArab(String text) {
    return Text(
      text,
      textAlign: TextAlign.right,
      style: TextStyle(
        fontSize: 20,
        height: 1.8,
      ),
    );
  }

  Widget doaArti(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }

