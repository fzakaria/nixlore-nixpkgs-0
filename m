From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qmk: Remove pkgsCross
Date: Tue, 25 Aug 2026 22:06:20 +0000
Message-ID: <556550.patch.3ff0e997e95a@nixpkgs.nixlore.dev>
In-Reply-To: <556550@nixpkgs.nixlore.dev>
References: <556550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556550/commits/3ff0e997e95a15d402025bd89f9c7e74c792c989
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmk/package.nix | 43 ++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/qm/qmk/package.nix b/pkgs/by-name/qm/qmk/package.nix
index 07ce3589c831..e0dfefaf9126 100644
--- a/pkgs/by-name/qm/qmk/package.nix
+++ b/pkgs/by-name/qm/qmk/package.nix
@@ -2,17 +2,32 @@
   lib,
   python3Packages,
   fetchPypi,
-  pkgsCross,
   avrdude,
   bootloadhid,
   dfu-programmer,
   dfu-util,
   wb32-dfu-updater,
-  gcc-arm-embedded,
   gnumake,
   teensy-loader-cli,
+  binutils,
+  gcc,
+  libc,
 }:
-
+let
+  runtimeBuildTools = [
+    avrdude
+    bootloadhid
+    dfu-programmer
+    dfu-util
+    wb32-dfu-updater
+    teensy-loader-cli
+    gnumake
+    binutils
+    binutils.bintools
+    gcc
+    libc
+  ];
+in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "qmk";
   version = "1.2.0";
@@ -42,25 +57,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pillow
   ];
 
-  propagatedBuildInputs = [
-    # Binaries need to be in the path so this is in propagatedBuildInputs
-    avrdude
-    bootloadhid
-    dfu-programmer
-    dfu-util
-    wb32-dfu-updater
-    teensy-loader-cli
-    gcc-arm-embedded
-    gnumake
-    pkgsCross.avr.buildPackages.binutils
-    pkgsCross.avr.buildPackages.binutils.bintools
-    pkgsCross.avr.buildPackages.gcc
-    pkgsCross.avr.libc
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath runtimeBuildTools}"
   ];
 
   # no tests implemented
   doCheck = false;
 
+  # Passthru helper for getting the AVR-targetting QMK
+  passthru.avr = pkgsCross.buildPackages.qmk;
+
   meta = {
     homepage = "https://github.com/qmk/qmk_cli";
     description = "Program to help users work with QMK Firmware";
