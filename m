From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyqt6: enable QtPdf
Date: Thu, 05 Feb 2026 12:58:34 +0000
Message-ID: <487224.patch.96168d424d1a@nixpkgs.nixlore.dev>
In-Reply-To: <487224@nixpkgs.nixlore.dev>
References: <487224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487224/commits/96168d424d1aaa671a26c843ea63284ffef5c462
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.x.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index b6168ae165d5..5d6bd6d8337e 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -21,6 +21,7 @@
   withSerialPort ? false,
   cups,
   withSpeech ? true,
+  withPdf ? true,
 }:
 
 buildPythonPackage rec {
@@ -104,7 +105,8 @@ buildPythonPackage rec {
     ++ lib.optional withWebSockets qtwebsockets
     ++ lib.optional withLocation qtlocation
     ++ lib.optional withSerialPort qtserialport
-    ++ lib.optional withSpeech qtspeech;
+    ++ lib.optional withSpeech qtspeech
+    ++ lib.optional withPdf qtwebengine;
 
   buildInputs =
     with qt6Packages;
@@ -121,7 +123,8 @@ buildPythonPackage rec {
     ++ lib.optional withWebSockets qtwebsockets
     ++ lib.optional withLocation qtlocation
     ++ lib.optional withSerialPort qtserialport
-    ++ lib.optional withSpeech qtspeech;
+    ++ lib.optional withSpeech qtspeech
+    ++ lib.optional withPdf qtwebengine;
 
   propagatedBuildInputs =
     # ld: library not found for -lcups
@@ -151,7 +154,8 @@ buildPythonPackage rec {
   # ++ lib.optional withConnectivity "PyQt6.QtConnectivity"
   ++ lib.optional withLocation "PyQt6.QtPositioning"
   ++ lib.optional withSerialPort "PyQt6.QtSerialPort"
-  ++ lib.optional withSpeech "PyQt6.QtTextToSpeech";
+  ++ lib.optional withSpeech "PyQt6.QtTextToSpeech"
+  ++ lib.optional withPdf "PyQt6.QtPdf";
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-address-of-temporary";
 
