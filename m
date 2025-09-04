From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/53] python3Packages.systembridgemodels: 4.2.4 -> 4.2.5
Date: Thu, 04 Sep 2025 14:03:55 +0000
Message-ID: <440176.patch.c44fb5fb7be3@nixpkgs.nixlore.dev>
In-Reply-To: <440176@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176/commits/c44fb5fb7be3ba3f1e622d6b95b1344ed7118ef7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/timmo001/system-bridge-models/releases/tag/4.2.5
---
 .../systembridgemodels/default.nix            | 28 ++++++-------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/systembridgemodels/default.nix b/pkgs/development/python-modules/systembridgemodels/default.nix
index 69d876ab2d2d..c4d522841d2f 100644
--- a/pkgs/development/python-modules/systembridgemodels/default.nix
+++ b/pkgs/development/python-modules/systembridgemodels/default.nix
@@ -4,14 +4,13 @@
   pythonOlder,
   fetchFromGitHub,
   setuptools,
-  incremental,
   pytestCheckHook,
   syrupy,
 }:
 
 buildPythonPackage rec {
   pname = "systembridgemodels";
-  version = "4.2.4";
+  version = "4.2.5";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -20,25 +19,10 @@ buildPythonPackage rec {
     owner = "timmo001";
     repo = "system-bridge-models";
     tag = version;
-    hash = "sha256-FjHDd7nI30ChaClL0b1ME9Zv+DV0BiMsfgGOKQF/qBk=";
+    hash = "sha256-k7QENmfw27qxacB6j1F8ywYfZyQC27PvnkWWQayk310=";
   };
 
-  postPatch = ''
-    substituteInPlace requirements_setup.txt \
-      --replace-fail ">=" " #"
-
-    substituteInPlace systembridgemodels/_version.py \
-      --replace-fail ", dev=0" ""
-  '';
-
-  build-system = [
-    incremental
-    setuptools
-  ];
-
-  pythonRelaxDeps = [ "incremental" ];
-
-  dependencies = [ incremental ];
+  build-system = [ setuptools ];
 
   pythonImportsCheck = [ "systembridgemodels" ];
 
@@ -52,6 +36,12 @@ buildPythonPackage rec {
     "test_update"
   ];
 
+  disabledTestPaths = [
+    # https://github.com/timmo001/system-bridge-models/commit/9523179e73b6a13b9987fa861d77bfeeb88203a7
+    "tests/test_update.py"
+    "tests/test_version.py"
+  ];
+
   pytestFlags = [ "--snapshot-warn-unused" ];
 
   meta = {
