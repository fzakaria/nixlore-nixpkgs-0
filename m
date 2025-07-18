From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.formulaic: 1.1.1 -> 1.2.0
Date: Fri, 18 Jul 2025 01:41:58 +0000
Message-ID: <426255.patch.b5a4bebab203@nixpkgs.nixlore.dev>
In-Reply-To: <426255@nixpkgs.nixlore.dev>
References: <426255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426255/commits/b5a4bebab20371a4199f45fd8b2965f229079345
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/matthewwardrop/formulaic/compare/v1.1.1...v1.2.0
changelog: https://github.com/matthewwardrop/formulaic/releases/tag/v1.2.0
---
 .../python-modules/formulaic/default.nix      | 38 ++++++++++++-------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/formulaic/default.nix b/pkgs/development/python-modules/formulaic/default.nix
index 7faabf98b3d6..c8a60523aa9f 100644
--- a/pkgs/development/python-modules/formulaic/default.nix
+++ b/pkgs/development/python-modules/formulaic/default.nix
@@ -1,59 +1,69 @@
 {
   lib,
-  astor,
   buildPythonPackage,
+  pythonOlder,
   fetchFromGitHub,
   hatch-vcs,
   hatchling,
   interface-meta,
+  narwhals,
   numpy,
   pandas,
-  pytestCheckHook,
-  pythonOlder,
   scipy,
-  sympy,
   typing-extensions,
   wrapt,
+  pyarrow,
+  polars,
+  sympy,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "formulaic";
-  version = "1.1.1";
+  version = "1.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "matthewwardrop";
     repo = "formulaic";
     tag = "v${version}";
-    hash = "sha256-7vmnibL0PMZWL/unUQxN4GtLPSYKmGnhDNtE5GRDFHk=";
+    hash = "sha256-+MyMxtX3DCmluf+8dvo0uulc1AeKE6les1xiRGVWjPU=";
   };
 
   env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
-  nativeBuildInputs = [
+  build-system = [
     hatchling
     hatch-vcs
   ];
 
-  propagatedBuildInputs = [
-    astor
+  dependencies = [
+    narwhals
     numpy
     pandas
     scipy
     wrapt
     typing-extensions
     interface-meta
-    sympy
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    arrow = [ pyarrow ];
+    polars = [ polars ];
+    calculus = [ sympy ];
+  };
+
+  nativeCheckInputs =
+    [
+      pytestCheckHook
+    ]
+    ++ optional-dependencies.arrow
+    ++ optional-dependencies.calculus;
 
   pythonImportsCheck = [ "formulaic" ];
 
-  disabledTestPaths = [ "tests/transforms/test_poly.py" ];
-
   meta = with lib; {
     description = "High-performance implementation of Wilkinson formulas";
     homepage = "https://matthewwardrop.github.io/formulaic/";
