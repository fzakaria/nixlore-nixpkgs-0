From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python-qt: add Qt6 support
Date: Wed, 27 Aug 2025 13:25:20 +0000
Message-ID: <437521.patch.75d36de2dc6e@nixpkgs.nixlore.dev>
In-Reply-To: <437521@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521/commits/75d36de2dc6ee270782d2a6533ec4182c2ffdf3a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/python-qt/default.nix           | 78 +++++++++++++++----
 pkgs/top-level/python-packages.nix            |  2 +
 pkgs/top-level/qt5-packages.nix               |  2 +
 pkgs/top-level/qt6-packages.nix               |  4 +
 4 files changed, 69 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/python-qt/default.nix b/pkgs/development/libraries/python-qt/default.nix
index ea8baf25eea5..a194bde96551 100644
--- a/pkgs/development/libraries/python-qt/default.nix
+++ b/pkgs/development/libraries/python-qt/default.nix
@@ -1,16 +1,28 @@
 {
   lib,
   stdenv,
+
   fetchFromGitHub,
+
   python3,
   qmake,
-  qtwebengine,
-  qtxmlpatterns,
+
+  qt5compat ? null,
+  qtbase,
+  qtdeclarative,
+  qtsvg,
   qttools,
+  qtwebengine,
+  qtxmlpatterns ? null,
 
-  withWebengine ? false, # vulnerable, so disabled by default
+  qt6Support ? false,
 }:
 
+let
+  qtVersion = lib.getVersion qtbase;
+  pyVersion = lib.getVersion python3;
+  versions = "Qt${lib.versions.major qtVersion}-Python${lib.versions.majorMinor pyVersion}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "python-qt";
   version = "3.6.1";
@@ -24,18 +36,50 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     qmake
+    qtdeclarative
+    qtsvg
     qttools
-    qtxmlpatterns
   ]
-  ++ lib.optionals withWebengine [
-    qtwebengine
+  ++ lib.optionals qt6Support [
+    qt5compat
+    qtwebengine # optional and vulnerable in Qt5
+  ]
+  ++ lib.optionals (!qt6Support) [
+    qtxmlpatterns
   ];
 
   buildInputs = [ python3 ];
 
+  env.QTDIR = "${qtbase}"; # Used to find qtcoreversion.h
+
+  # generated cpp is available for many Qt5 versions but not Qt6
+  # ref. https://github.com/MeVisLab/pythonqt#binding-generator
+  preConfigure = lib.optionalString qt6Support (
+    let
+      includePaths = lib.concatMapStringsSep ":" (p: "${p}/include") [
+        qtbase
+        qtdeclarative
+        qtsvg
+        qttools
+        qtwebengine
+      ];
+    in
+    ''
+      pushd generator
+      qmake $qmakeFlags CONFIG+=Release generator.pro
+      make -j $NIX_BUILD_CORES
+      ./pythonqt_generator \
+        --include-paths=${includePaths} \
+        --qt-version=${qtVersion} \
+        qtscript_masterinclude.h \
+        build_all.txt
+      popd
+    ''
+  );
+
   qmakeFlags = [
     "PYTHON_DIR=${python3}"
-    "PYTHON_VERSION=3.${python3.sourceVersion.minor}"
+    "PYTHON_VERSION=${lib.versions.majorMinor pyVersion}"
   ];
 
   dontWrapQtApps = true;
@@ -49,20 +93,20 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install_name_tool -id \
-      $out/lib/libPythonQt-Qt5-Python3.${python3.sourceVersion.minor}.dylib \
-      $out/lib/libPythonQt-Qt5-Python3.${python3.sourceVersion.minor}.dylib
-    install_name_tool -change \
-               libPythonQt-Qt5-Python3.${python3.sourceVersion.minor}.3.dylib \
-      $out/lib/libPythonQt-Qt5-Python3.${python3.sourceVersion.minor}.3.dylib \
-      -id \
-      $out/lib/libPythonQt_QtAll-Qt5-Python3.${python3.sourceVersion.minor}.dylib \
-      $out/lib/libPythonQt_QtAll-Qt5-Python3.${python3.sourceVersion.minor}.dylib
+    install_name_tool \
+      -id $out/lib/libPythonQt-${versions}.dylib \
+          $out/lib/libPythonQt-${versions}.dylib
+
+    install_name_tool \
+      -change      libPythonQt-${versions}.3.dylib \
+          $out/lib/libPythonQt-${versions}.3.dylib \
+      -id $out/lib/libPythonQt_QtAll-${versions}.dylib \
+          $out/lib/libPythonQt_QtAll-${versions}.dylib
   '';
 
   meta = {
     description = "PythonQt is a dynamic Python binding for the Qt framework. It offers an easy way to embed the Python scripting language into your C++ Qt applications";
-    homepage = "https://pythonqt.sourceforge.net/";
+    homepage = "https://mevislab.github.io/pythonqt/";
     license = lib.licenses.lgpl21;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ hlolli ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4518f9bb5f45..ae82f1d904ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15403,6 +15403,8 @@ self: super: with self; {
 
   python-qt = toPythonModule (pkgs.python-qt.override { python3 = self.python; });
 
+  python-qt-qt6 = toPythonModule (pkgs.qt6Packages.python-qt.override { python3 = self.python; });
+
   python-rabbitair = callPackage ../development/python-modules/python-rabbitair { };
 
   python-rapidjson = callPackage ../development/python-modules/python-rapidjson { };
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 73baf1bc0cc0..50186a0761c0 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -154,6 +154,8 @@ makeScopeWithSplicing' {
 
         pulseaudio-qt = callPackage ../development/libraries/pulseaudio-qt { };
 
+        python-qt = callPackage ../development/libraries/python-qt { };
+
         qca = callPackage ../development/libraries/qca {
           inherit (libsForQt5) qtbase;
         };
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 1f47e74579e3..cf2afebe72c2 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -134,6 +134,10 @@ makeScopeWithSplicing' {
         suffix = "qt6";
       };
 
+      python-qt = callPackage ../development/libraries/python-qt {
+        qt6Support = true;
+      };
+
       sailfish-access-control-plugin =
         callPackage ../development/libraries/sailfish-access-control-plugin
           { };
