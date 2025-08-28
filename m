From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sparklines: Move to pyproject, switch license GPLv3+ -> MIT
Date: Thu, 28 Aug 2025 18:16:42 +0000
Message-ID: <437984.patch.3f6f23155a8a@nixpkgs.nixlore.dev>
In-Reply-To: <437984@nixpkgs.nixlore.dev>
References: <437984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437984/commits/3f6f23155a8aafdd06756c87bad7fe679588fe17
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sparklines/default.nix     | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sparklines/default.nix b/pkgs/development/python-modules/sparklines/default.nix
index afcf086f0cca..493112410477 100644
--- a/pkgs/development/python-modules/sparklines/default.nix
+++ b/pkgs/development/python-modules/sparklines/default.nix
@@ -2,14 +2,15 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  future,
+  hatchling,
+  termcolor,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "sparklines";
   version = "0.7.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deeplook";
@@ -18,17 +19,29 @@ buildPythonPackage rec {
     sha256 = "sha256-jiMrxZMWN+moap0bDH+uy66gF4XdGst9HJpnboJrQm4=";
   };
 
-  propagatedBuildInputs = [ future ];
+  propagatedBuildInputs = [
+    hatchling
+    termcolor
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "sparklines" ];
 
+  postPatch = ''
+    export TMPDIR=$PWD/tmp
+    mkdir -p $TMPDIR
+    substituteInPlace tests/test_sparkline.py \
+      --replace-fail "/tmp/" "$TMPDIR/"
+  '';
+
   meta = with lib; {
     description = "This Python package implements Edward Tufte's concept of sparklines, but limited to text only";
     mainProgram = "sparklines";
     homepage = "https://github.com/deeplook/sparklines";
-    maintainers = with maintainers; [ rhoriguchi ];
-    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      rhoriguchi
+    ];
+    license = licenses.mit;
   };
 }
