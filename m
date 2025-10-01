From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.symengine: cleanup
Date: Wed, 01 Oct 2025 05:36:46 +0000
Message-ID: <447644.patch.1d4e4b48d918@nixpkgs.nixlore.dev>
In-Reply-To: <447644@nixpkgs.nixlore.dev>
References: <447644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447644/commits/1d4e4b48d918bf1dbaa6181223bd03d778ea0724
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/symengine/default.nix      | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/symengine/default.nix b/pkgs/development/python-modules/symengine/default.nix
index 9b5a0b4fd9ec..0033cc62d303 100644
--- a/pkgs/development/python-modules/symengine/default.nix
+++ b/pkgs/development/python-modules/symengine/default.nix
@@ -3,19 +3,17 @@
   buildPythonPackage,
   fetchFromGitHub,
   cython,
+  setuptools,
   cmake,
   symengine,
   pytest,
   sympy,
   python,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "symengine";
   version = "0.14.1";
-
-  build-system = [ setuptools ];
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -25,19 +23,24 @@ buildPythonPackage rec {
     hash = "sha256-adzODm7gAqwAf7qzfRQ1AG8mC3auiXM4OsV/0h+ZmUg=";
   };
 
-  env = {
-    SymEngine_DIR = "${symengine}";
-  };
-
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "'cython>=0.29.24'" "'cython'"
   '';
 
+  build-system = [
+    cython
+    setuptools
+  ];
+
   dontUseCmakeConfigure = true;
+
   nativeBuildInputs = [
     cmake
-    cython
+  ];
+
+  buildInputs = [
+    symengine
   ];
 
   nativeCheckInputs = [
@@ -47,15 +50,17 @@ buildPythonPackage rec {
 
   checkPhase = ''
     runHook preCheck
+
     mkdir empty && cd empty
     ${python.interpreter} ../bin/test_python.py
+
     runHook postCheck
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Python library providing wrappers to SymEngine";
     homepage = "https://github.com/symengine/symengine.py";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
