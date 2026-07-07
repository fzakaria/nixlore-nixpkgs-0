From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] espeak{edit,-classic}: move to by-name/
Date: Tue, 07 Jul 2026 21:54:11 +0000
Message-ID: <539391.patch.fc2adf8c8e91@nixpkgs.nixlore.dev>
In-Reply-To: <539391@nixpkgs.nixlore.dev>
References: <539391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539391/commits/fc2adf8c8e91d8b80511a312d3dbdab187b5f160
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/espeak/default.nix    | 45 -----------
 pkgs/applications/audio/espeak/edit.nix       | 79 -------------------
 ...akedit-configurable-path-espeak-data.patch | 15 ----
 .../espeakedit-configurable-sox-path.patch    | 27 -------
 .../espeak/espeakedit-fix-makefile.patch      | 26 ------
 .../audio/espeak/espeakedit-gcc6.patch        | 57 -------------
 .../audio/espeak/espeakedit-wxgtk30.patch     | 32 --------
 pkgs/applications/audio/espeak/gcc6.patch     | 13 ---
 pkgs/by-name/es/espeak-classic/gcc6.patch     | 13 +++
 pkgs/by-name/es/espeak-classic/package.nix    | 45 +++++++++++
 ...akedit-configurable-path-espeak-data.patch | 15 ++++
 .../espeakedit-configurable-sox-path.patch    | 27 +++++++
 .../espeakedit/espeakedit-fix-makefile.patch  | 26 ++++++
 .../es/espeakedit/espeakedit-gcc6.patch       | 57 +++++++++++++
 .../es/espeakedit/espeakedit-wxgtk30.patch    | 32 ++++++++
 pkgs/by-name/es/espeakedit/gcc6.patch         | 13 +++
 pkgs/by-name/es/espeakedit/package.nix        | 79 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 18 files changed, 307 insertions(+), 298 deletions(-)
 delete mode 100644 pkgs/applications/audio/espeak/default.nix
 delete mode 100644 pkgs/applications/audio/espeak/edit.nix
 delete mode 100644 pkgs/applications/audio/espeak/espeakedit-configurable-path-espeak-data.patch
 delete mode 100644 pkgs/applications/audio/espeak/espeakedit-configurable-sox-path.patch
 delete mode 100644 pkgs/applications/audio/espeak/espeakedit-fix-makefile.patch
 delete mode 100644 pkgs/applications/audio/espeak/espeakedit-gcc6.patch
 delete mode 100644 pkgs/applications/audio/espeak/espeakedit-wxgtk30.patch
 delete mode 100644 pkgs/applications/audio/espeak/gcc6.patch
 create mode 100644 pkgs/by-name/es/espeak-classic/gcc6.patch
 create mode 100644 pkgs/by-name/es/espeak-classic/package.nix
 create mode 100644 pkgs/by-name/es/espeakedit/espeakedit-configurable-path-espeak-data.patch
 create mode 100644 pkgs/by-name/es/espeakedit/espeakedit-configurable-sox-path.patch
 create mode 100644 pkgs/by-name/es/espeakedit/espeakedit-fix-makefile.patch
 create mode 100644 pkgs/by-name/es/espeakedit/espeakedit-gcc6.patch
 create mode 100644 pkgs/by-name/es/espeakedit/espeakedit-wxgtk30.patch
 create mode 100644 pkgs/by-name/es/espeakedit/gcc6.patch
 create mode 100644 pkgs/by-name/es/espeakedit/package.nix

diff --git a/pkgs/applications/audio/espeak/default.nix b/pkgs/applications/audio/espeak/default.nix
deleted file mode 100644
index b2d68e2c24bf..000000000000
--- a/pkgs/applications/audio/espeak/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  portaudio,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "espeak";
-  version = "1.48.04";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/espeak/espeak-${finalAttrs.version}-source.zip";
-    sha256 = "0n86gwh9pw0jqqpdz7mxggllfr8k0r7pc67ayy7w5z6z79kig6mz";
-  };
-
-  nativeBuildInputs = [ unzip ];
-  buildInputs = [ portaudio ];
-
-  patches = [
-    ./gcc6.patch
-  ];
-
-  prePatch = ''
-    sed -e s,/bin/ln,ln,g -i src/Makefile
-    sed -e 's,^CXXFLAGS=-O2,CXXFLAGS=-O2 -D PATH_ESPEAK_DATA=\\\"$(DATADIR)\\\",' -i src/Makefile
-  ''
-  + (lib.optionalString (portaudio.api_version == 19) ''
-    cp src/portaudio19.h src/portaudio.h
-  '');
-
-  configurePhase = ''
-    cd src
-    makeFlags="PREFIX=$out DATADIR=$out/share/espeak-data"
-  '';
-
-  meta = {
-    description = "Compact open source software speech synthesizer";
-    mainProgram = "espeak";
-    homepage = "https://espeak.sourceforge.net/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/audio/espeak/edit.nix b/pkgs/applications/audio/espeak/edit.nix
deleted file mode 100644
index 13d31d066065..000000000000
--- a/pkgs/applications/audio/espeak/edit.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  unzip,
-  portaudio,
-  wxwidgets_3_2,
-  sox,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "espeakedit";
-  version = "1.48.03";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/espeak/espeakedit-${finalAttrs.version}.zip";
-    sha256 = "0x8s7vpb7rw5x37yjzy1f98m4f2csdg89libb74fm36gn8ly0hli";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    unzip
-  ];
-  buildInputs = [
-    portaudio
-    wxwidgets_3_2
-  ];
-
-  # TODO:
-  # Uhm, seems like espeakedit still wants espeak-data/ in $HOME, even thought
-  # it should use $espeak/share/espeak-data. Have to contact upstream to get
-  # this fixed.
-  #
-  # Workaround:
-  #  cp -r $(nix-build -A espeak)/share/espeak-data ~
-  #  chmod +w ~/espeak-data
-
-  patches = [
-    ./gcc6.patch
-    ./espeakedit-fix-makefile.patch
-    ./espeakedit-configurable-sox-path.patch
-    ./espeakedit-configurable-path-espeak-data.patch
-    ./espeakedit-gcc6.patch
-    ./espeakedit-wxgtk30.patch
-  ];
-
-  postPatch = ''
-    # Disable -Wall flag because it's noisy
-    sed -i "s/-Wall//g" src/Makefile
-
-    # Fixup paths (file names from above espeak-configurable* patches)
-    for file in src/compiledata.cpp src/readclause.cpp src/speech.h; do
-        sed -e "s|@sox@|${sox}/bin/sox|" \
-            -e "s|@prefix@|$out|" \
-            -i "$file"
-    done
-  ''
-  + lib.optionalString (portaudio.api_version == 19) ''
-    cp src/portaudio19.h src/portaudio.h
-  '';
-
-  buildPhase = ''
-    make -C src
-  '';
-
-  installPhase = ''
-    mkdir -p "$out/bin"
-    cp src/espeakedit "$out/bin"
-  '';
-
-  meta = {
-    description = "Phoneme editor for espeak";
-    mainProgram = "espeakedit";
-    homepage = "https://espeak.sourceforge.net/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/audio/espeak/espeakedit-configurable-path-espeak-data.patch b/pkgs/applications/audio/espeak/espeakedit-configurable-path-espeak-data.patch
deleted file mode 100644
index e5c761a11b35..000000000000
--- a/pkgs/applications/audio/espeak/espeakedit-configurable-path-espeak-data.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-Don't hardcode /usr, use @prefix@.
-
-Author: Bjørn Forsman
-diff -uNr espeakedit-1.48.03.orig/src/speech.h espeakedit-1.48.03/src/speech.h
---- espeakedit-1.48.03.orig/src/speech.h	2014-03-04 17:48:12.000000000 +0100
-+++ espeakedit-1.48.03/src/speech.h	2014-07-22 18:21:40.860790719 +0200
-@@ -58,7 +58,7 @@
- 
- // will look for espeak_data directory here, and also in user's home directory
- #ifndef PATH_ESPEAK_DATA
--   #define PATH_ESPEAK_DATA  "/usr/share/espeak-data"
-+   #define PATH_ESPEAK_DATA  "@prefix@/share/espeak-data"
- #endif
- 
- typedef unsigned short USHORT;
diff --git a/pkgs/applications/audio/espeak/espeakedit-configurable-sox-path.patch b/pkgs/applications/audio/espeak/espeakedit-configurable-sox-path.patch
deleted file mode 100644
index 1c5dfc21941a..000000000000
--- a/pkgs/applications/audio/espeak/espeakedit-configurable-sox-path.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-Make the path to 'sox' configurable by marking it '@sox@' (easy to match with sed).
-
-Author: Bjørn Forsman
-diff -uNr espeakedit-1.48.03.orig/src/compiledata.cpp espeakedit-1.48.03/src/compiledata.cpp
---- espeakedit-1.48.03.orig/src/compiledata.cpp	2014-03-04 17:48:11.000000000 +0100
-+++ espeakedit-1.48.03/src/compiledata.cpp	2014-07-22 16:38:50.261388452 +0200
-@@ -1884,7 +1884,7 @@
-             fname2 = msg;
-         }
- 
--        sprintf(command,"sox \"%s%s.wav\" -r %d -c1 -t wav %s\n",path_source,fname2,samplerate_native, fname_temp);
-+        sprintf(command,"@sox@ \"%s%s.wav\" -r %d -c1 -t wav %s\n",path_source,fname2,samplerate_native, fname_temp);
-         if(system(command) != 0)
-         {
-             failed = 1;
-diff -uNr espeakedit-1.48.03.orig/src/readclause.cpp espeakedit-1.48.03/src/readclause.cpp
---- espeakedit-1.48.03.orig/src/readclause.cpp	2014-03-04 17:48:11.000000000 +0100
-+++ espeakedit-1.48.03/src/readclause.cpp	2014-07-22 16:38:37.190440504 +0200
-@@ -892,7 +892,7 @@
- 			if((fd_temp = mkstemp(fname_temp)) >= 0)
- 			{
- 				close(fd_temp);
--				sprintf(command,"sox \"%s\" -r %d -c1 -t wav %s\n", fname, samplerate, fname_temp);
-+				sprintf(command,"@sox@ \"%s\" -r %d -c1 -t wav %s\n", fname, samplerate, fname_temp);
- 				if(system(command) == 0)
- 				{
- 					fname = fname_temp;
diff --git a/pkgs/applications/audio/espeak/espeakedit-fix-makefile.patch b/pkgs/applications/audio/espeak/espeakedit-fix-makefile.patch
deleted file mode 100644
index 9f8a65d2b0ca..000000000000
--- a/pkgs/applications/audio/espeak/espeakedit-fix-makefile.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-Fix broken Makefile:
-
-* fix syntax error (missing '\' to continue line):
-    Makefile:19: *** recipe commences before first target.  Stop.
-* Get portaudio library flags from pkg-config (to get -Lpath/to/portaudio/lib etc.)
-
-Author: Bjørn Forsman
-diff -uNr espeakedit-1.48.03.orig/src/Makefile espeakedit-1.48.03/src/Makefile
---- espeakedit-1.48.03.orig/src/Makefile	2013-03-13 15:52:02.000000000 +0100
-+++ espeakedit-1.48.03/src/Makefile	2014-07-22 15:34:17.524114822 +0200
-@@ -12,12 +12,11 @@
- 
- WX_LIBS = -pthread   `wx-config --libs`
- 
--LIBS=-lstdc++ -lportaudio
-+LIBS=-lstdc++ `pkg-config --libs portaudio-2.0`
- #LIBS=-lstdc++ /usr/lib/x86_64-linux-gnu/libportaudio.so.2
- 
--CPPFLAGS =  -Wall -g -fexceptions `wx-config --cflags`
--	-I/usr/include/wx-2.8 \
--	-DGTK_NO_CHECK_CASTS -D__WXGTK__ -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES
-+CPPFLAGS =  -Wall -g -fexceptions `wx-config --cflags` \
-+	-DGTK_NO_CHECK_CASTS -D__WXGTK__ -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES \
- 	-D_LARGEFILE_SOURCE=1 -DNO_GCC_PRAGMA -D_ESPEAKEDIT
- 
- CXXFLAGS = -O2  -Wall -fexceptions `wx-config --cflags` \
diff --git a/pkgs/applications/audio/espeak/espeakedit-gcc6.patch b/pkgs/applications/audio/espeak/espeakedit-gcc6.patch
deleted file mode 100644
index 1e0cb20bbf76..000000000000
--- a/pkgs/applications/audio/espeak/espeakedit-gcc6.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-diff --git i/src/compiledata.cpp w/src/compiledata.cpp
-index f1bcb30..30e9e2d 100755
---- i/src/compiledata.cpp
-+++ w/src/compiledata.cpp
-@@ -212,7 +212,7 @@ enum {
- 	kTUNE_SPLIT,
- };
- 
--static const char utf8_bom[] = {0xef,0xbb,0xbf,0};
-+static const char utf8_bom[] = {char(0xef),char(0xbb),char(0xbf),0};
- 
- static keywtab_t k_intonation[] = {
- 	{"tune",      0,   kTUNE},
-diff --git i/src/espeakedit.cpp w/src/espeakedit.cpp
-index bde03ea..071689d 100755
---- i/src/espeakedit.cpp
-+++ w/src/espeakedit.cpp
-@@ -744,7 +744,7 @@ void MyFrame::OnTools(wxCommandEvent& event)
- 	int debug_flag=0;
- 	char fname_log[sizeof(path_dsource)+12];
- 	char err_fname[sizeof(path_home)+15];
--	static const char utf8_bom[] = {0xef,0xbb,0xbf,0};
-+	static const char utf8_bom[] = {char(0xef),char(0xbb),char(0xbf),0};
- 
- 	switch(event.GetId())
- 	{
-diff --git i/src/extras.cpp w/src/extras.cpp
-index fa6ac3b..ee68f59 100644
---- i/src/extras.cpp
-+++ w/src/extras.cpp
-@@ -335,16 +335,16 @@ void Lexicon_It(int pass)
- 	static const char *vowels1 = "aeiou";
- 	static const char *vowels2 = "aeou";
- 
--	static const char ex1[] = {'a',0xc3,0xac,0};  // aì
--	static const char ex2[] = {'e',0xc3,0xac,0};  // eì
--	static const char ex3[] = {0xc3,0xb9,'a',0};  // ùa
--	static const char ex4[] = {0xc3,0xb9,'e',0};  // ùe
--	static const char ex5[] = {0xc3,0xb9,'i',0};  // ùi
--	static const char ex6[] = {0xc3,0xb9,'o',0};  // ùo
--	static const char ex7[] = {'c',0xc3,0xac,'a',0};  // cìa
--	static const char ex8[] = {'c',0xc3,0xac,'o',0};  // cìo
--	static const char ex9[] = {'c',0xc3,0xac,'u',0};  // cìu
--	static const char ex10[] = {'g','l',0xc3,0xac,0};  // glì
-+	static const char ex1[] = {'a',char(0xc3),char(0xac),0};  // aì
-+	static const char ex2[] = {'e',char(0xc3),char(0xac),0};  // eì
-+	static const char ex3[] = {char(0xc3),char(0xb9),'a',0};  // ùa
-+	static const char ex4[] = {char(0xc3),char(0xb9),'e',0};  // ùe
-+	static const char ex5[] = {char(0xc3),char(0xb9),'i',0};  // ùi
-+	static const char ex6[] = {char(0xc3),char(0xb9),'o',0};  // ùo
-+	static const char ex7[] = {'c',char(0xc3),char(0xac),'a',0};  // cìa
-+	static const char ex8[] = {'c',char(0xc3),char(0xac),'o',0};  // cìo
-+	static const char ex9[] = {'c',char(0xc3),char(0xac),'u',0};  // cìu
-+	static const char ex10[] = {'g','l',char(0xc3),char(0xac),0};  // glì
- 
- 
- 	static const char *exceptions[] = {ex1, ex2, ex3, ex4, ex5, ex6, ex7, ex8, ex9, ex10, NULL};
diff --git a/pkgs/applications/audio/espeak/espeakedit-wxgtk30.patch b/pkgs/applications/audio/espeak/espeakedit-wxgtk30.patch
deleted file mode 100644
index 04e578824986..000000000000
--- a/pkgs/applications/audio/espeak/espeakedit-wxgtk30.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff -uNr a/src/espeakedit.cpp b/src/espeakedit.cpp
---- a/src/espeakedit.cpp
-+++ b/src/espeakedit.cpp
-@@ -123,7 +126,7 @@ bool MyApp::OnInit(void)
- {//=====================
- 
- int j;
--wxChar *p;
-+const wxChar *p;
- char param[120];
- 
- 
-diff -uNr a/src/spect.cpp b/src/spect.cpp
---- a/src/spect.cpp
-+++ b/src/spect.cpp
-@@ -1,6 +1,7 @@
- /***************************************************************************
-  *   Copyright (C) 2005 to 2007 by Jonathan Duddington                     *
-  *   email: jonsd@users.sourceforge.net                                    *
-+ *   Copyright (C) 2013 by Reece H. Dunn                                   *
-  *                                                                         *
-  *   This program is free software; you can redistribute it and/or modify  *
-  *   it under the terms of the GNU General Public License as published by  *
-@@ -92,6 +93,8 @@ float SpectTilt(int value, int freq)
- 
- 
- SpectFrame::SpectFrame(SpectFrame *copy)
-+	: FONT_SMALL(8,wxSWISS,wxNORMAL,wxNORMAL)
-+	, FONT_MEDIUM(9,wxSWISS,wxNORMAL,wxNORMAL)
- {//=====================================
- 
- 	int  ix;
diff --git a/pkgs/applications/audio/espeak/gcc6.patch b/pkgs/applications/audio/espeak/gcc6.patch
deleted file mode 100644
index 58036ecbe509..000000000000
--- a/pkgs/applications/audio/espeak/gcc6.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git c/src/tr_languages.cpp i/src/tr_languages.cpp
-index ec210a5..9503f47 100755
---- c/src/tr_languages.cpp
-+++ i/src/tr_languages.cpp
-@@ -198,7 +198,7 @@ static const unsigned short chars_ignore_zwnj_hyphen[] = {
- 	0x200d,  1, // zero width joiner
- 	0, 0 };
- 
--const char string_ordinal[] = {0xc2,0xba,0};  // masculine ordinal character, UTF-8
-+const char string_ordinal[] = {char(0xc2),char(0xba),0};  // masculine ordinal character, UTF-8
- 
- 
- static Translator* NewTranslator(void)
diff --git a/pkgs/by-name/es/espeak-classic/gcc6.patch b/pkgs/by-name/es/espeak-classic/gcc6.patch
new file mode 100644
index 000000000000..58036ecbe509
--- /dev/null
+++ b/pkgs/by-name/es/espeak-classic/gcc6.patch
@@ -0,0 +1,13 @@
+diff --git c/src/tr_languages.cpp i/src/tr_languages.cpp
+index ec210a5..9503f47 100755
+--- c/src/tr_languages.cpp
++++ i/src/tr_languages.cpp
+@@ -198,7 +198,7 @@ static const unsigned short chars_ignore_zwnj_hyphen[] = {
+ 	0x200d,  1, // zero width joiner
+ 	0, 0 };
+ 
+-const char string_ordinal[] = {0xc2,0xba,0};  // masculine ordinal character, UTF-8
++const char string_ordinal[] = {char(0xc2),char(0xba),0};  // masculine ordinal character, UTF-8
+ 
+ 
+ static Translator* NewTranslator(void)
diff --git a/pkgs/by-name/es/espeak-classic/package.nix b/pkgs/by-name/es/espeak-classic/package.nix
new file mode 100644
index 000000000000..b2d68e2c24bf
--- /dev/null
+++ b/pkgs/by-name/es/espeak-classic/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  portaudio,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "espeak";
+  version = "1.48.04";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/espeak/espeak-${finalAttrs.version}-source.zip";
+    sha256 = "0n86gwh9pw0jqqpdz7mxggllfr8k0r7pc67ayy7w5z6z79kig6mz";
+  };
+
+  nativeBuildInputs = [ unzip ];
+  buildInputs = [ portaudio ];
+
+  patches = [
+    ./gcc6.patch
+  ];
+
+  prePatch = ''
+    sed -e s,/bin/ln,ln,g -i src/Makefile
+    sed -e 's,^CXXFLAGS=-O2,CXXFLAGS=-O2 -D PATH_ESPEAK_DATA=\\\"$(DATADIR)\\\",' -i src/Makefile
+  ''
+  + (lib.optionalString (portaudio.api_version == 19) ''
+    cp src/portaudio19.h src/portaudio.h
+  '');
+
+  configurePhase = ''
+    cd src
+    makeFlags="PREFIX=$out DATADIR=$out/share/espeak-data"
+  '';
+
+  meta = {
+    description = "Compact open source software speech synthesizer";
+    mainProgram = "espeak";
+    homepage = "https://espeak.sourceforge.net/";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/es/espeakedit/espeakedit-configurable-path-espeak-data.patch b/pkgs/by-name/es/espeakedit/espeakedit-configurable-path-espeak-data.patch
new file mode 100644
index 000000000000..e5c761a11b35
--- /dev/null
+++ b/pkgs/by-name/es/espeakedit/espeakedit-configurable-path-espeak-data.patch
@@ -0,0 +1,15 @@
+Don't hardcode /usr, use @prefix@.
+
+Author: Bjørn Forsman
+diff -uNr espeakedit-1.48.03.orig/src/speech.h espeakedit-1.48.03/src/speech.h
+--- espeakedit-1.48.03.orig/src/speech.h	2014-03-04 17:48:12.000000000 +0100
++++ espeakedit-1.48.03/src/speech.h	2014-07-22 18:21:40.860790719 +0200
+@@ -58,7 +58,7 @@
+ 
+ // will look for espeak_data directory here, and also in user's home directory
+ #ifndef PATH_ESPEAK_DATA
+-   #define PATH_ESPEAK_DATA  "/usr/share/espeak-data"
++   #define PATH_ESPEAK_DATA  "@prefix@/share/espeak-data"
+ #endif
+ 
+ typedef unsigned short USHORT;
diff --git a/pkgs/by-name/es/espeakedit/espeakedit-configurable-sox-path.patch b/pkgs/by-name/es/espeakedit/espeakedit-configurable-sox-path.patch
new file mode 100644
index 000000000000..1c5dfc21941a
--- /dev/null
+++ b/pkgs/by-name/es/espeakedit/espeakedit-configurable-sox-path.patch
@@ -0,0 +1,27 @@
+Make the path to 'sox' configurable by marking it '@sox@' (easy to match with sed).
+
+Author: Bjørn Forsman
+diff -uNr espeakedit-1.48.03.orig/src/compiledata.cpp espeakedit-1.48.03/src/compiledata.cpp
+--- espeakedit-1.48.03.orig/src/compiledata.cpp	2014-03-04 17:48:11.000000000 +0100
++++ espeakedit-1.48.03/src/compiledata.cpp	2014-07-22 16:38:50.261388452 +0200
+@@ -1884,7 +1884,7 @@
+             fname2 = msg;
+         }
+ 
+-        sprintf(command,"sox \"%s%s.wav\" -r %d -c1 -t wav %s\n",path_source,fname2,samplerate_native, fname_temp);
++        sprintf(command,"@sox@ \"%s%s.wav\" -r %d -c1 -t wav %s\n",path_source,fname2,samplerate_native, fname_temp);
+         if(system(command) != 0)
+         {
+             failed = 1;
+diff -uNr espeakedit-1.48.03.orig/src/readclause.cpp espeakedit-1.48.03/src/readclause.cpp
+--- espeakedit-1.48.03.orig/src/readclause.cpp	2014-03-04 17:48:11.000000000 +0100
++++ espeakedit-1.48.03/src/readclause.cpp	2014-07-22 16:38:37.190440504 +0200
+@@ -892,7 +892,7 @@
+ 			if((fd_temp = mkstemp(fname_temp)) >= 0)
+ 			{
+ 				close(fd_temp);
+-				sprintf(command,"sox \"%s\" -r %d -c1 -t wav %s\n", fname, samplerate, fname_temp);
++				sprintf(command,"@sox@ \"%s\" -r %d -c1 -t wav %s\n", fname, samplerate, fname_temp);
+ 				if(system(command) == 0)
+ 				{
+ 					fname = fname_temp;
diff --git a/pkgs/by-name/es/espeakedit/espeakedit-fix-makefile.patch b/pkgs/by-name/es/espeakedit/espeakedit-fix-makefile.patch
new file mode 100644
index 000000000000..9f8a65d2b0ca
--- /dev/null
+++ b/pkgs/by-name/es/espeakedit/espeakedit-fix-makefile.patch
@@ -0,0 +1,26 @@
+Fix broken Makefile:
+
+* fix syntax error (missing '\' to continue line):
+    Makefile:19: *** recipe commences before first target.  Stop.
+* Get portaudio library flags from pkg-config (to get -Lpath/to/portaudio/lib etc.)
+
+Author: Bjørn Forsman
+diff -uNr espeakedit-1.48.03.orig/src/Makefile espeakedit-1.48.03/src/Makefile
+--- espeakedit-1.48.03.orig/src/Makefile	2013-03-13 15:52:02.000000000 +0100
++++ espeakedit-1.48.03/src/Makefile	2014-07-22 15:34:17.524114822 +0200
+@@ -12,12 +12,11 @@
+ 
+ WX_LIBS = -pthread   `wx-config --libs`
+ 
+-LIBS=-lstdc++ -lportaudio
++LIBS=-lstdc++ `pkg-config --libs portaudio-2.0`
+ #LIBS=-lstdc++ /usr/lib/x86_64-linux-gnu/libportaudio.so.2
+ 
+-CPPFLAGS =  -Wall -g -fexceptions `wx-config --cflags`
+-	-I/usr/include/wx-2.8 \
+-	-DGTK_NO_CHECK_CASTS -D__WXGTK__ -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES
++CPPFLAGS =  -Wall -g -fexceptions `wx-config --cflags` \
++	-DGTK_NO_CHECK_CASTS -D__WXGTK__ -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES \
+ 	-D_LARGEFILE_SOURCE=1 -DNO_GCC_PRAGMA -D_ESPEAKEDIT
+ 
+ CXXFLAGS = -O2  -Wall -fexceptions `wx-config --cflags` \
diff --git a/pkgs/by-name/es/espeakedit/espeakedit-gcc6.patch b/pkgs/by-name/es/espeakedit/espeakedit-gcc6.patch
new file mode 100644
index 000000000000..1e0cb20bbf76
--- /dev/null
+++ b/pkgs/by-name/es/espeakedit/espeakedit-gcc6.patch
@@ -0,0 +1,57 @@
+diff --git i/src/compiledata.cpp w/src/compiledata.cpp
+index f1bcb30..30e9e2d 100755
+--- i/src/compiledata.cpp
++++ w/src/compiledata.cpp
+@@ -212,7 +212,7 @@ enum {
+ 	kTUNE_SPLIT,
+ };
+ 
+-static const char utf8_bom[] = {0xef,0xbb,0xbf,0};
++static const char utf8_bom[] = {char(0xef),char(0xbb),char(0xbf),0};
+ 
+ static keywtab_t k_intonation[] = {
+ 	{"tune",      0,   kTUNE},
+diff --git i/src/espeakedit.cpp w/src/espeakedit.cpp
+index bde03ea..071689d 100755
+--- i/src/espeakedit.cpp
++++ w/src/espeakedit.cpp
+@@ -744,7 +744,7 @@ void MyFrame::OnTools(wxCommandEvent& event)
+ 	int debug_flag=0;
+ 	char fname_log[sizeof(path_dsource)+12];
+ 	char err_fname[sizeof(path_home)+15];
+-	static const char utf8_bom[] = {0xef,0xbb,0xbf,0};
++	static const char utf8_bom[] = {char(0xef),char(0xbb),char(0xbf),0};
+ 
+ 	switch(event.GetId())
+ 	{
+diff --git i/src/extras.cpp w/src/extras.cpp
+index fa6ac3b..ee68f59 100644
+--- i/src/extras.cpp
++++ w/src/extras.cpp
+@@ -335,16 +335,16 @@ void Lexicon_It(int pass)
+ 	static const char *vowels1 = "aeiou";
+ 	static const char *vowels2 = "aeou";
+ 
+-	static const char ex1[] = {'a',0xc3,0xac,0};  // aì
+-	static const char ex2[] = {'e',0xc3,0xac,0};  // eì
+-	static const char ex3[] = {0xc3,0xb9,'a',0};  // ùa
+-	static const char ex4[] = {0xc3,0xb9,'e',0};  // ùe
+-	static const char ex5[] = {0xc3,0xb9,'i',0};  // ùi
+-	static const char ex6[] = {0xc3,0xb9,'o',0};  // ùo
+-	static const char ex7[] = {'c',0xc3,0xac,'a',0};  // cìa
+-	static const char ex8[] = {'c',0xc3,0xac,'o',0};  // cìo
+-	static const char ex9[] = {'c',0xc3,0xac,'u',0};  // cìu
+-	static const char ex10[] = {'g','l',0xc3,0xac,0};  // glì
++	static const char ex1[] = {'a',char(0xc3),char(0xac),0};  // aì
++	static const char ex2[] = {'e',char(0xc3),char(0xac),0};  // eì
++	static const char ex3[] = {char(0xc3),char(0xb9),'a',0};  // ùa
++	static const char ex4[] = {char(0xc3),char(0xb9),'e',0};  // ùe
++	static const char ex5[] = {char(0xc3),char(0xb9),'i',0};  // ùi
++	static const char ex6[] = {char(0xc3),char(0xb9),'o',0};  // ùo
++	static const char ex7[] = {'c',char(0xc3),char(0xac),'a',0};  // cìa
++	static const char ex8[] = {'c',char(0xc3),char(0xac),'o',0};  // cìo
++	static const char ex9[] = {'c',char(0xc3),char(0xac),'u',0};  // cìu
++	static const char ex10[] = {'g','l',char(0xc3),char(0xac),0};  // glì
+ 
+ 
+ 	static const char *exceptions[] = {ex1, ex2, ex3, ex4, ex5, ex6, ex7, ex8, ex9, ex10, NULL};
diff --git a/pkgs/by-name/es/espeakedit/espeakedit-wxgtk30.patch b/pkgs/by-name/es/espeakedit/espeakedit-wxgtk30.patch
new file mode 100644
index 000000000000..04e578824986
--- /dev/null
+++ b/pkgs/by-name/es/espeakedit/espeakedit-wxgtk30.patch
@@ -0,0 +1,32 @@
+diff -uNr a/src/espeakedit.cpp b/src/espeakedit.cpp
+--- a/src/espeakedit.cpp
++++ b/src/espeakedit.cpp
+@@ -123,7 +126,7 @@ bool MyApp::OnInit(void)
+ {//=====================
+ 
+ int j;
+-wxChar *p;
++const wxChar *p;
+ char param[120];
+ 
+ 
+diff -uNr a/src/spect.cpp b/src/spect.cpp
+--- a/src/spect.cpp
++++ b/src/spect.cpp
+@@ -1,6 +1,7 @@
+ /***************************************************************************
+  *   Copyright (C) 2005 to 2007 by Jonathan Duddington                     *
+  *   email: jonsd@users.sourceforge.net                                    *
++ *   Copyright (C) 2013 by Reece H. Dunn                                   *
+  *                                                                         *
+  *   This program is free software; you can redistribute it and/or modify  *
+  *   it under the terms of the GNU General Public License as published by  *
+@@ -92,6 +93,8 @@ float SpectTilt(int value, int freq)
+ 
+ 
+ SpectFrame::SpectFrame(SpectFrame *copy)
++	: FONT_SMALL(8,wxSWISS,wxNORMAL,wxNORMAL)
++	, FONT_MEDIUM(9,wxSWISS,wxNORMAL,wxNORMAL)
+ {//=====================================
+ 
+ 	int  ix;
diff --git a/pkgs/by-name/es/espeakedit/gcc6.patch b/pkgs/by-name/es/espeakedit/gcc6.patch
new file mode 100644
index 000000000000..58036ecbe509
--- /dev/null
+++ b/pkgs/by-name/es/espeakedit/gcc6.patch
@@ -0,0 +1,13 @@
+diff --git c/src/tr_languages.cpp i/src/tr_languages.cpp
+index ec210a5..9503f47 100755
+--- c/src/tr_languages.cpp
++++ i/src/tr_languages.cpp
+@@ -198,7 +198,7 @@ static const unsigned short chars_ignore_zwnj_hyphen[] = {
+ 	0x200d,  1, // zero width joiner
+ 	0, 0 };
+ 
+-const char string_ordinal[] = {0xc2,0xba,0};  // masculine ordinal character, UTF-8
++const char string_ordinal[] = {char(0xc2),char(0xba),0};  // masculine ordinal character, UTF-8
+ 
+ 
+ static Translator* NewTranslator(void)
diff --git a/pkgs/by-name/es/espeakedit/package.nix b/pkgs/by-name/es/espeakedit/package.nix
new file mode 100644
index 000000000000..13d31d066065
--- /dev/null
+++ b/pkgs/by-name/es/espeakedit/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  unzip,
+  portaudio,
+  wxwidgets_3_2,
+  sox,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "espeakedit";
+  version = "1.48.03";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/espeak/espeakedit-${finalAttrs.version}.zip";
+    sha256 = "0x8s7vpb7rw5x37yjzy1f98m4f2csdg89libb74fm36gn8ly0hli";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    unzip
+  ];
+  buildInputs = [
+    portaudio
+    wxwidgets_3_2
+  ];
+
+  # TODO:
+  # Uhm, seems like espeakedit still wants espeak-data/ in $HOME, even thought
+  # it should use $espeak/share/espeak-data. Have to contact upstream to get
+  # this fixed.
+  #
+  # Workaround:
+  #  cp -r $(nix-build -A espeak)/share/espeak-data ~
+  #  chmod +w ~/espeak-data
+
+  patches = [
+    ./gcc6.patch
+    ./espeakedit-fix-makefile.patch
+    ./espeakedit-configurable-sox-path.patch
+    ./espeakedit-configurable-path-espeak-data.patch
+    ./espeakedit-gcc6.patch
+    ./espeakedit-wxgtk30.patch
+  ];
+
+  postPatch = ''
+    # Disable -Wall flag because it's noisy
+    sed -i "s/-Wall//g" src/Makefile
+
+    # Fixup paths (file names from above espeak-configurable* patches)
+    for file in src/compiledata.cpp src/readclause.cpp src/speech.h; do
+        sed -e "s|@sox@|${sox}/bin/sox|" \
+            -e "s|@prefix@|$out|" \
+            -i "$file"
+    done
+  ''
+  + lib.optionalString (portaudio.api_version == 19) ''
+    cp src/portaudio19.h src/portaudio.h
+  '';
+
+  buildPhase = ''
+    make -C src
+  '';
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp src/espeakedit "$out/bin"
+  '';
+
+  meta = {
+    description = "Phoneme editor for espeak";
+    mainProgram = "espeakedit";
+    homepage = "https://espeak.sourceforge.net/";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc70e4476e16..8744e19d9a9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8678,12 +8678,8 @@ with pkgs;
     eval = false;
   } emacs.pkgs;
 
-  espeak-classic = callPackage ../applications/audio/espeak { };
-
   espeak = espeak-ng;
 
-  espeakedit = callPackage ../applications/audio/espeak/edit.nix { };
-
   evolution-data-server-gtk4 = evolution-data-server.override {
     withGtk3 = false;
     withGtk4 = true;
