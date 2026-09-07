From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] esptool: 5.3.1 -> 5.4.0
Date: Mon, 07 Sep 2026 20:01:26 +0000
Message-ID: <561006.patch.266625e650c0@nixpkgs.nixlore.dev>
In-Reply-To: <561006@nixpkgs.nixlore.dev>
References: <561006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561006/commits/266625e650c04ade0b615736d598e2fbf0c1220d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/espressif/esptool/compare/v5.3.1...v5.4.0

Changelog: https://github.com/espressif/esptool/blob/v5.4.0/CHANGELOG.md
---
 pkgs/by-name/es/esptool/package.nix | 30 +++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/es/esptool/package.nix b/pkgs/by-name/es/esptool/package.nix
index a431be78c64f..c060967da07d 100644
--- a/pkgs/by-name/es/esptool/package.nix
+++ b/pkgs/by-name/es/esptool/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "esptool";
-  version = "5.3.1";
+  version = "5.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "espressif";
     repo = "esptool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oHQ6rkMnzvjtP/dg+tyc7Dw+D/WuWDqRwqePKBBnjCw=";
+    hash = "sha256-oQdRwPQvIqK9m5h1Tah+1ltSHD4KQ4xf1rTXDhxv2+o=";
   };
 
   postPatch = ''
@@ -30,16 +30,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
-  dependencies = with python3Packages; [
-    bitstring
-    click
-    cryptography
-    intelhex
-    pyserial
-    pyyaml
-    reedsolo
-    rich-click
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      bitstring
+      click
+      cryptography
+      esp-pylib
+      intelhex
+      pyserial
+      pyyaml
+      reedsolo
+      rich-click
+    ]
+    ++ esp-pylib.optional-dependencies.cli
+    ++ esp-pylib.optional-dependencies.ide
+    ++ esp-pylib.optional-dependencies.serial;
 
   optional-dependencies = with python3Packages; {
     hsm = [ python-pkcs11 ];
