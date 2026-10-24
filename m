From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyghidra: 3.1.0 -> 3.2.0
Date: Sat, 24 Oct 2026 19:27:05 +0000
Message-ID: <578454.patch.5506a700cc56@nixpkgs.nixlore.dev>
In-Reply-To: <578454@nixpkgs.nixlore.dev>
References: <578454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578454/commits/5506a700cc56109b381d83f65f8b310ecba5506b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyghidra/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyghidra/default.nix b/pkgs/development/python-modules/pyghidra/default.nix
index 51bc4fe5f384..5874eb1aabc5 100644
--- a/pkgs/development/python-modules/pyghidra/default.nix
+++ b/pkgs/development/python-modules/pyghidra/default.nix
@@ -7,16 +7,17 @@
   pytest-datadir,
   pytestCheckHook,
   setuptools,
+  typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyghidra";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-IQasEx65pJkKee6E3C05p5LPey0N5eqvGw5tfS0pC7Y=";
+    hash = "sha256-EihZeU4xOUf4dci9GAerY4a5Zk0ayfGB9r8/rmoYPY4=";
   };
 
   pythonRelaxDeps = [ "jpype1" ];
@@ -26,6 +27,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     jpype1
     packaging
+    typing-extensions
   ];
 
   nativeCheckInputs = [
@@ -55,7 +57,7 @@ buildPythonPackage (finalAttrs: {
     description = "Native CPython for Ghidra";
     homepage = "https://pypi.org/project/pyghidra";
     license = lib.licenses.asl20;
-    mainProgram = "pyghidra";
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pyghidra";
   };
 })
