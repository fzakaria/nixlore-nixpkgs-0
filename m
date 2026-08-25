From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qmk: Use contemporary python packaging guidelines
Date: Tue, 25 Aug 2026 22:06:19 +0000
Message-ID: <556550.patch.a3db8eb0cac4@nixpkgs.nixlore.dev>
In-Reply-To: <556550@nixpkgs.nixlore.dev>
References: <556550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556550/commits/a3db8eb0cac43fa09314f4e9670b45c58706d7eb
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmk/package.nix | 68 +++++++++++++++++----------------
 1 file changed, 35 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/qm/qmk/package.nix b/pkgs/by-name/qm/qmk/package.nix
index 9883fa4cdba1..07ce3589c831 100644
--- a/pkgs/by-name/qm/qmk/package.nix
+++ b/pkgs/by-name/qm/qmk/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
   pkgsCross,
   avrdude,
@@ -13,7 +13,7 @@
   teensy-loader-cli,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "qmk";
   version = "1.2.0";
   pyproject = true;
@@ -23,38 +23,40 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-FkvRbExAGyt2XuTwF7z6gUGULd82KWHEy6GXXYyyikg=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  build-system = with python3Packages; [
     setuptools
   ];
 
-  propagatedBuildInputs =
-    with python3.pkgs;
-    [
-      dotty-dict
-      hid
-      hjson
-      jsonschema
-      milc
-      pygments
-      pyserial
-      pyusb
-      pillow
-    ]
-    ++ [
-      # Binaries need to be in the path so this is in propagatedBuildInputs
-      avrdude
-      bootloadhid
-      dfu-programmer
-      dfu-util
-      wb32-dfu-updater
-      teensy-loader-cli
-      gcc-arm-embedded
-      gnumake
-      pkgsCross.avr.buildPackages.binutils
-      pkgsCross.avr.buildPackages.binutils.bintools
-      pkgsCross.avr.buildPackages.gcc
-      pkgsCross.avr.libc
-    ];
+  dependencies = with python3Packages; [
+    dotty-dict
+    hid
+    hjson
+    jsonschema
+    milc
+    pygments
+    pyserial
+    pyusb
+    pillow
+  ];
+
+  propagatedBuildInputs = [
+    # Binaries need to be in the path so this is in propagatedBuildInputs
+    avrdude
+    bootloadhid
+    dfu-programmer
+    dfu-util
+    wb32-dfu-updater
+    teensy-loader-cli
+    gcc-arm-embedded
+    gnumake
+    pkgsCross.avr.buildPackages.binutils
+    pkgsCross.avr.buildPackages.binutils.bintools
+    pkgsCross.avr.buildPackages.gcc
+    pkgsCross.avr.libc
+  ];
 
   # no tests implemented
   doCheck = false;
@@ -76,8 +78,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
         - qmk lint
       - ... and many more!
     '';
-    license = lib.licenses.mit;
-    maintainers = [ ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.RossSmyth ];
     mainProgram = "qmk";
   };
 })
