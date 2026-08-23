From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyisbn: 1.3.1 -> 1.4.3
Date: Sun, 23 Aug 2026 08:11:22 +0000
Message-ID: <555669.patch.9bee9e362d34@nixpkgs.nixlore.dev>
In-Reply-To: <555669@nixpkgs.nixlore.dev>
References: <555669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555669/commits/9bee9e362d3488df6819a83ae225c5f80f316631
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/JNRowe/pyisbn/releases/tag/v1.4.3
---
 .../python-modules/pyisbn/default.nix          | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyisbn/default.nix b/pkgs/development/python-modules/pyisbn/default.nix
index 0b5b037afd71..c831b45eb56e 100644
--- a/pkgs/development/python-modules/pyisbn/default.nix
+++ b/pkgs/development/python-modules/pyisbn/default.nix
@@ -2,28 +2,33 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  setuptools,
   hypothesis,
-  pytestCheckHook,
   pytest-cov-stub,
+  pytestCheckHook,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "pyisbn";
-  version = "1.3.1";
+  version = "1.4.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-cPVjgXlps/8IUGieULx/917puGXD+A+DWWSxMGxO1Rk=";
+    hash = "sha256-qPOS8G/ZUqH23mvhSKcs93s8UfpXIxIc0cIgGvRjpbM=";
   };
 
-  build-system = [ setuptools ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.0,<0.10.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
 
   nativeCheckInputs = [
     hypothesis
-    pytestCheckHook
     pytest-cov-stub
+    pytestCheckHook
   ];
 
   pythonImportsCheck = [ "pyisbn" ];
@@ -31,6 +36,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python module for working with 10- and 13-digit ISBNs";
     homepage = "https://github.com/JNRowe/pyisbn";
+    changelog = "https://github.com/JNRowe/pyisbn/releases/tag/v${version}";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
   };
