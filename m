From: "SandWood Jones" <sandwoodjones@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nifskope: change upstream source
Date: Tue, 11 Nov 2025 16:52:57 +0000
Message-ID: <460706.patch.d688dba229ac@nixpkgs.nixlore.dev>
In-Reply-To: <460706@nixpkgs.nixlore.dev>
References: <460706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460706/commits/d688dba229ac758a52e42695ffa25d27bab3a0c6
X-GitHub-Login: SandWoodJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/nifskope/default.nix      | 32 ++++-----------
 .../nifskope/external-lib-paths.patch         | 33 ----------------
 .../graphics/nifskope/no-sse-on-arm.patch     | 19 ---------
 .../graphics/nifskope/qttools-bins.patch      | 22 -----------
 pkgs/tools/graphics/nifskope/zlib.patch       | 39 -------------------
 5 files changed, 7 insertions(+), 138 deletions(-)
 delete mode 100644 pkgs/tools/graphics/nifskope/external-lib-paths.patch
 delete mode 100644 pkgs/tools/graphics/nifskope/no-sse-on-arm.patch
 delete mode 100644 pkgs/tools/graphics/nifskope/qttools-bins.patch
 delete mode 100644 pkgs/tools/graphics/nifskope/zlib.patch

diff --git a/pkgs/tools/graphics/nifskope/default.nix b/pkgs/tools/graphics/nifskope/default.nix
index 5d74c450fd5b..20b8d0adb2d3 100644
--- a/pkgs/tools/graphics/nifskope/default.nix
+++ b/pkgs/tools/graphics/nifskope/default.nix
@@ -5,44 +5,26 @@
   qmake,
   qtbase,
   qttools,
-  replaceVars,
   libGLU,
-  zlib,
   wrapQtAppsHook,
-  fetchpatch,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "nifskope";
-  version = "2.0.dev7";
+  version = "2.0.dev11-20251031";
 
   src = fetchFromGitHub {
-    owner = "niftools";
+    owner = "fo76utils";
     repo = "nifskope";
-    rev = "47b788d26ae0fa12e60e8e7a4f0fa945a510c7b2"; # `v${version}` doesn't work with submodules
-    hash = "sha256-8TNXDSZ3okeMtuGEHpKOnKyY/Z/w4auG5kjgmUexF/M=";
+    rev = "v${version}";
+    hash = "sha256-m8M4Hqvoza5JfAsbDIETVP4CS8gPd/Wxna0Sg9I4Gok=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    ./external-lib-paths.patch
-    ./zlib.patch
-    (replaceVars ./qttools-bins.patch {
-      qttools = "${qttools.dev}/bin";
-    })
-    (fetchpatch {
-      name = "qt512-build-fix.patch";
-      url = "https://github.com/niftools/nifskope/commit/30954e7f01f3d779a2a1fd37d363e8a6ad560bd3.patch";
-      sha256 = "0d6xjj2mjjhdd7w1aig5f75jksjni16jyj0lxsz51pys6xqb6fpj";
-    })
-  ]
-  ++ (lib.optional stdenv.hostPlatform.isAarch64 ./no-sse-on-arm.patch);
-
   buildInputs = [
     qtbase
     qttools
     libGLU
-    zlib
   ];
   nativeBuildInputs = [
     qmake
@@ -65,7 +47,7 @@ stdenv.mkDerivation {
     cp release/NifSkope $out/bin/
     cp ./res/nifskope.png $out/share/pixmaps/
     cp release/{nif.xml,kfm.xml,style.qss} $d/
-    cp res/shaders/*.frag res/shaders/*.prog res/shaders/*.vert $d/shaders/
+    cp res/shaders/* $d/shaders/
     cp ./res/lang/*.ts ./res/lang/*.tm $d/lang/
     cp ./install/linux-install/nifskope.desktop $out/share/applications
 
@@ -79,7 +61,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    homepage = "https://github.com/niftools/nifskope";
+    homepage = "https://github.com/fo76utils/nifskope";
     description = "Tool for analyzing and editing NetImmerse/Gamebryo '*.nif' files";
     maintainers = [ ];
     platforms = platforms.linux;
diff --git a/pkgs/tools/graphics/nifskope/external-lib-paths.patch b/pkgs/tools/graphics/nifskope/external-lib-paths.patch
deleted file mode 100644
index a7f329caf74f..000000000000
--- a/pkgs/tools/graphics/nifskope/external-lib-paths.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/NifSkope.pro b/NifSkope.pro
-index 1c0bc5a..cc29fc5 100644
---- a/NifSkope.pro
-+++ b/NifSkope.pro
-@@ -330,14 +330,14 @@ nvtristrip {
- }
- 
- qhull {
--    !*msvc*:QMAKE_CFLAGS += -isystem ../nifskope/lib/qhull/src
--    !*msvc*:QMAKE_CXXFLAGS += -isystem ../nifskope/lib/qhull/src
-+    !*msvc*:QMAKE_CFLAGS += -isystem ./lib/qhull/src
-+    !*msvc*:QMAKE_CXXFLAGS += -isystem ./lib/qhull/src
-     else:INCLUDEPATH += lib/qhull/src
-     HEADERS += $$files($$PWD/lib/qhull/src/libqhull/*.h, false)
- }
- 
- gli {
--    !*msvc*:QMAKE_CXXFLAGS += -isystem ../nifskope/lib/gli/gli -isystem ../nifskope/lib/gli/external
-+    !*msvc*:QMAKE_CXXFLAGS += -isystem ./lib/gli/gli -isystem ./lib/gli/external
-     else:INCLUDEPATH += lib/gli/gli lib/gli/external
-     HEADERS += $$files($$PWD/lib/gli/gli/*.hpp, true)
-     HEADERS += $$files($$PWD/lib/gli/gli/*.inl, true)
-@@ -346,8 +346,8 @@ gli {
- }
- 
- zlib {
--    !*msvc*:QMAKE_CFLAGS += -isystem ../nifskope/lib/zlib
--    !*msvc*:QMAKE_CXXFLAGS += -isystem ../nifskope/lib/zlib
-+    !*msvc*:QMAKE_CFLAGS += -isystem ./lib/zlib
-+    !*msvc*:QMAKE_CXXFLAGS += -isystem ./lib/zlib
-     else:INCLUDEPATH += lib/zlib
-     HEADERS += $$files($$PWD/lib/zlib/*.h, false)
-     SOURCES += $$files($$PWD/lib/zlib/*.c, false)
diff --git a/pkgs/tools/graphics/nifskope/no-sse-on-arm.patch b/pkgs/tools/graphics/nifskope/no-sse-on-arm.patch
deleted file mode 100644
index 452fb1a76d5d..000000000000
--- a/pkgs/tools/graphics/nifskope/no-sse-on-arm.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/NifSkope.pro b/NifSkope.pro
-index cc29fc5..b17bb6e 100644
---- a/NifSkope.pro
-+++ b/NifSkope.pro
-@@ -428,13 +428,10 @@ win32 {
- 	#  Optimization flags
- 	QMAKE_CXXFLAGS_DEBUG -= -O0 -g
- 	QMAKE_CXXFLAGS_DEBUG *= -Og -g3
--	QMAKE_CXXFLAGS_RELEASE *= -O3 -mfpmath=sse
-+	QMAKE_CXXFLAGS_RELEASE *= -O3
- 
- 	# C++11 Support
- 	QMAKE_CXXFLAGS_RELEASE *= -std=c++14
--
--	#  Extension flags
--	QMAKE_CXXFLAGS_RELEASE *= -msse2 -msse
- }
- 
- win32 {
diff --git a/pkgs/tools/graphics/nifskope/qttools-bins.patch b/pkgs/tools/graphics/nifskope/qttools-bins.patch
deleted file mode 100644
index 5d85f9ef4fdd..000000000000
--- a/pkgs/tools/graphics/nifskope/qttools-bins.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/NifSkope_targets.pri b/NifSkope_targets.pri
-index 05324c2..d8389b1 100644
---- a/NifSkope_targets.pri
-+++ b/NifSkope_targets.pri
-@@ -11,7 +11,7 @@ else:EXE = ""
- ## lupdate / lrelease
- ###############################
- 
--QMAKE_LUPDATE = $$[QT_INSTALL_BINS]/lupdate$${EXE}
-+QMAKE_LUPDATE = @qttools@/lupdate$${EXE}
- exists($$QMAKE_LUPDATE) {
- 	# Make target for Updating .ts
- 	updatets.target = updatets
-@@ -23,7 +23,7 @@ exists($$QMAKE_LUPDATE) {
- 	message("lupdate could not be found, ignoring make target")
- }
- 
--QMAKE_LRELEASE = $$[QT_INSTALL_BINS]/lrelease$${EXE}
-+QMAKE_LRELEASE = @qttools@/lrelease$${EXE}
- exists($$QMAKE_LRELEASE) {
- 	# Build Step for Releasing .ts->.qm
- 	updateqm.input = TRANSLATIONS
diff --git a/pkgs/tools/graphics/nifskope/zlib.patch b/pkgs/tools/graphics/nifskope/zlib.patch
deleted file mode 100644
index ff4c8ca31118..000000000000
--- a/pkgs/tools/graphics/nifskope/zlib.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-diff --git a/NifSkope.pro b/NifSkope.pro
-index 89b8471f6410..8e136ddf44c6 100644
---- a/NifSkope.pro
-+++ b/NifSkope.pro
-@@ -17,7 +17,7 @@ contains(QT_VERSION, ^5\\.[0-6]\\..*) {
- CONFIG += c++14
-
- # Dependencies
--CONFIG += nvtristrip qhull zlib lz4 fsengine gli
-+CONFIG += nvtristrip qhull lz4 fsengine gli
-
- # Debug/Release options
- CONFIG(debug, debug|release) {
-@@ -345,14 +345,6 @@ gli {
-     HEADERS += $$files($$PWD/lib/gli/external/glm/*.inl, true)
- }
-
--zlib {
--    !*msvc*:QMAKE_CFLAGS += -isystem ./lib/zlib
--    !*msvc*:QMAKE_CXXFLAGS += -isystem ./lib/zlib
--    else:INCLUDEPATH += lib/zlib
--    HEADERS += $$files($$PWD/lib/zlib/*.h, false)
--    SOURCES += $$files($$PWD/lib/zlib/*.c, false)
--}
--
- lz4 {
-     DEFINES += LZ4_STATIC XXH_PRIVATE_API
-
-@@ -442,6 +434,10 @@ win32 {
-     LIBS += -lopengl32 -lglu32
- }
-
-+unix {
-+  LIBS += -lz
-+}
-+
- unix:!macx {
- 	LIBS += -lGLU
- }
