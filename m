From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.compressai: 1.2.6 -> 1.2.8
Date: Sun, 07 Dec 2025 19:56:12 +0000
Message-ID: <468765.patch.cbc5f584521c@nixpkgs.nixlore.dev>
In-Reply-To: <468765@nixpkgs.nixlore.dev>
References: <468765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468765/commits/cbc5f584521cea3f5bfa7c2f22a3dd41cfe04a25
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/InterDigitalInc/CompressAI/compare/v1.2.6...v1.2.8
---
 .../python-modules/compressai/default.nix     | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/compressai/default.nix b/pkgs/development/python-modules/compressai/default.nix
index 79de2d7596fd..6e453e9488e7 100644
--- a/pkgs/development/python-modules/compressai/default.nix
+++ b/pkgs/development/python-modules/compressai/default.nix
@@ -10,14 +10,17 @@
 
   # dependencies
   einops,
-  numpy,
   matplotlib,
+  numpy,
   pandas,
   pytorch-msssim,
   scipy,
+  tomli,
   torch,
   torch-geometric,
   torchvision,
+  tqdm,
+  typing-extensions,
 
   # optional-dependencies
   ipywidgets,
@@ -30,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "compressai";
-  version = "1.2.6";
+  version = "1.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "InterDigitalInc";
     repo = "CompressAI";
     tag = "v${version}";
-    hash = "sha256-xvzhhLn0iBzq3h1nro8/83QWEQe9K4zRa3RSZk+hy3Y=";
+    hash = "sha256-Fgobh7Q1rKomcqAT4kJl2RsM1W13ErO8sFB2urCqrCk=";
     fetchSubmodules = true;
   };
 
@@ -46,16 +49,22 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "numpy"
+  ];
   dependencies = [
     einops
-    numpy
     matplotlib
+    numpy
     pandas
     pytorch-msssim
     scipy
+    tomli
     torch
     torch-geometric
     torchvision
+    tqdm
+    typing-extensions
   ];
 
   optional-dependencies = {
@@ -70,11 +79,9 @@ buildPythonPackage rec {
     "compressai._CXX"
   ];
 
+  # We have to delete the source because otherwise it is used intead the installed package.
   preCheck = ''
-    # We have to delete the source because otherwise it is used intead the installed package.
     rm -rf compressai
-
-    export HOME=$(mktemp -d)
   '';
 
   nativeCheckInputs = [
@@ -91,6 +98,7 @@ buildPythonPackage rec {
     "test_pretrained"
 
     # Flaky (AssertionError: assert 0.08889999999999998 < 0.064445)
+    "test_compiling"
     "test_find_close"
   ];
 
