From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.{pyqt6-,}qscintilla: use top-level callPackage
Date: Mon, 31 Aug 2026 12:33:35 +0000
Message-ID: <558376.patch.6ea306ead64d@nixpkgs.nixlore.dev>
In-Reply-To: <558376@nixpkgs.nixlore.dev>
References: <558376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558376/commits/6ea306ead64da8e798dba815cc169663176ed82c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../python-modules/qscintilla/default.nix     | 39 ++++++++++++-------
 pkgs/top-level/python-packages.nix            |  8 ++--
 2 files changed, 27 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/qscintilla/default.nix b/pkgs/development/python-modules/qscintilla/default.nix
index 4e757881f66a..64e10176c298 100644
--- a/pkgs/development/python-modules/qscintilla/default.nix
+++ b/pkgs/development/python-modules/qscintilla/default.nix
@@ -2,25 +2,34 @@
   lib,
   stdenv,
 
-  pythonPackages,
-  qmake,
-  qscintilla,
-  qtbase,
-  qtmacextras ? null,
+  buildPythonPackage,
+  isPy3k,
+  python,
+  pyqt-builder,
+  pyqt5,
+  pyqt6,
+  setuptools,
+  sip,
+
+  libsForQt5,
+  qt6Packages,
+
+  useQt6 ? true,
 }:
 
 let
-  qtVersion = lib.versions.major qtbase.version;
-  pyQtPackage = pythonPackages."pyqt${qtVersion}";
+  qtPackages = if useQt6 then qt6Packages else libsForQt5;
 
-  inherit (pythonPackages)
-    isPy3k
-    python
-    sip
-    pyqt-builder
+  inherit (qtPackages)
+    qmake
+    qscintilla
+    qtbase
     ;
+
+  qtVersion = lib.versions.major qtbase.version;
+  pyQtPackage = if useQt6 then pyqt6 else pyqt5;
 in
-pythonPackages.buildPythonPackage {
+buildPythonPackage {
   # Matches the `name` declared in Python/pyproject-qt${qtVersion}.toml upstream,
   # which is inconsistent between Qt5 ("QScintilla") and Qt6 ("PyQt6-QScintilla").
   pname = if qtVersion == "5" then "qscintilla" else "pyqt${qtVersion}-qscintilla";
@@ -35,7 +44,7 @@ pythonPackages.buildPythonPackage {
     qmake
     pyqt-builder
     qscintilla
-    pythonPackages.setuptools
+    setuptools
   ];
 
   buildInputs = [ qtbase ];
@@ -43,7 +52,7 @@ pythonPackages.buildPythonPackage {
   propagatedBuildInputs = [
     pyQtPackage
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ qtmacextras ];
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && !useQt6) [ libsForQt5.qtmacextras ];
 
   dontWrapQtApps = true;
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5915aeeab4ef..d6a849caae8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15833,9 +15833,7 @@ self: super: with self; {
     inherit (pkgs) mesa;
   };
 
-  pyqt6-qscintilla = pkgs.qt6Packages.callPackage ../development/python-modules/qscintilla {
-    pythonPackages = self;
-  };
+  pyqt6-qscintilla = callPackage ../development/python-modules/qscintilla { };
 
   pyqt6-sip = callPackage ../development/python-modules/pyqt/pyqt6-sip.nix {
     inherit (pkgs) mesa;
@@ -17589,8 +17587,8 @@ self: super: with self; {
 
   qreactor = callPackage ../development/python-modules/qreactor { };
 
-  qscintilla = pkgs.libsForQt5.callPackage ../development/python-modules/qscintilla {
-    pythonPackages = self;
+  qscintilla = callPackage ../development/python-modules/qscintilla {
+    useQt6 = false;
   };
 
   qstylizer = callPackage ../development/python-modules/qstylizer { };
