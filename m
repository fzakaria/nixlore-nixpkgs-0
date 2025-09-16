From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-sat: cleanup and convert to pyproject true
Date: Tue, 16 Sep 2025 08:52:32 +0000
Message-ID: <443368.patch.c01d7fbe0a0b@nixpkgs.nixlore.dev>
In-Reply-To: <443368@nixpkgs.nixlore.dev>
References: <443368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443368/commits/c01d7fbe0a0baf4ef37583687c697dc8026a7397
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix pytest import issue
    As described in https://github.com/NixOS/nixpkgs/issues/255262, `python
    -m pytest` adds the local directory to PYTHONPATH, which gives
    precendence to local imports. Remove the local `pysat` directory to only
    import the installed variant.
- convert to pyproject true
- update description
---
 .../python-modules/python-sat/default.nix     | 33 +++++++++++++++----
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index 6db040811517..7ff726cb5daf 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   fetchPypi,
   lib,
+  setuptools,
   six,
   pypblib,
   pytestCheckHook,
@@ -9,7 +10,9 @@
 buildPythonPackage rec {
   pname = "python-sat";
   version = "1.8.dev20";
-  format = "setuptools";
+  pyproject = true;
+
+  build-system = [ setuptools ];
 
   src = fetchPypi {
     inherit version;
@@ -17,26 +20,42 @@ buildPythonPackage rec {
     hash = "sha256-8uUi6DtPVh/87EWSgTtGq7UhAs+Glw8KARPkK3ukeMg=";
   };
 
-  # Build SAT solver backends in parallel and fix hard-coded g++ reference for
-  # darwin, where stdenv uses clang
+  # Fix hard-coded g++ reference for darwin, where stdenv uses clang
+  # FIXME: remove once https://github.com/pysathq/pysat/pull/204 is merged and
+  # has hit PyPI
   postPatch = ''
-    substituteInPlace solvers/prepare.py \
-      --replace-fail "&& make &&" "&& make -j$NIX_BUILD_CORES &&"
     substituteInPlace solvers/patches/glucose421.patch \
       --replace-fail "+CXX      := g++" "+CXX      := c++"
   '';
 
+  preBuild = ''
+    export MAKEFLAGS="-j$NIX_BUILD_CORES"
+  '';
+
   propagatedBuildInputs = [
     six
     pypblib
   ];
 
+  pythonImportsCheck = [
+    "pysat"
+    "pysat.examples"
+    "pysat.allies"
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTestPaths = [ "tests/test_unique_mus.py" ];
+  # Due to `python -m pytest` appending the local directory to `PYTHONPATH`,
+  # importing `pysat.examples` in the tests fails. Removing the `pysat`
+  # directory fixes since then only the installed version in `$out` is
+  # imported, which has `pysat.examples` correctly installed.
+  # See https://github.com/NixOS/nixpkgs/issues/255262
+  preCheck = ''
+    rm -r pysat
+  '';
 
   meta = with lib; {
-    description = "Toolkit to provide interface for various SAT (without optional dependancy py-aiger-cnf)";
+    description = "Toolkit for SAT-based prototyping in Python (without optional dependencies)";
     homepage = "https://github.com/pysathq/pysat";
     changelog = "https://pysathq.github.io/updates/";
     license = licenses.mit;
