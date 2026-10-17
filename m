From: "Edoardo Signorini" <mail@edoars.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pplpy: fix build
Date: Sat, 17 Oct 2026 14:49:29 +0000
Message-ID: <575291.patch.df836d42b3b7@nixpkgs.nixlore.dev>
In-Reply-To: <575291@nixpkgs.nixlore.dev>
References: <575291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575291/commits/df836d42b3b7b14a23d8a4a58c5730753c69633b
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pplpy/default.nix          | 43 ++++++++++++++-----
 1 file changed, 32 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pplpy/default.nix b/pkgs/development/python-modules/pplpy/default.nix
index 7384d25273a0..0aad95a8fa67 100644
--- a/pkgs/development/python-modules/pplpy/default.nix
+++ b/pkgs/development/python-modules/pplpy/default.nix
@@ -2,11 +2,14 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  python,
+  pkg-config,
   gmp,
   mpfr,
   libmpc,
   ppl,
   cython,
+  meson-python,
   cysignals,
   gmpy2,
   sphinx,
@@ -18,13 +21,20 @@
 buildPythonPackage rec {
   pname = "pplpy";
   version = "0.9.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-gonFDWgM4/nqysZmy0zbvYpxGVnnzHzwb3/bQDXQzF0=";
   };
 
+  postPatch = ''
+    # gmpy2 < 2.3 truncates instead of rounding when converting mpq to float.
+    # Remove once gmpy2 >= 2.3.
+    substituteInPlace ppl/mip_problem.pyx \
+      --replace-fail "3.3333333333333335" "3.33333333333333..."
+  '';
+
   buildInputs = [
     gmp
     mpfr
@@ -32,12 +42,18 @@ buildPythonPackage rec {
     ppl
   ];
 
+  build-system = [
+    cython
+    meson-python
+  ];
+
   nativeBuildInputs = [
+    pkg-config
+    ppl # ppl-config, used by meson to locate ppl
     sphinx # docbuild, called by make
   ];
 
-  propagatedBuildInputs = [
-    cython
+  dependencies = [
     cysignals
     gmpy2
   ];
@@ -47,20 +63,25 @@ buildPythonPackage rec {
     "doc"
   ];
 
-  postBuild = ''
-    # Find the build result in order to put it into PYTHONPATH. The doc
-    # build needs to import pplpy.
-    build_result="$PWD/$( find build/ -type d -name 'lib.*' | head -n1 )"
-
+  postInstall = ''
+    # The doc build needs to import pplpy.
     echo "Building documentation"
-    PYTHONPATH="$build_result:$PYTHONPATH" make -C docs html
-  '';
+    PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH" make -C docs html
 
-  postInstall = ''
     mkdir -p "$doc/share/doc"
     mv docs/build/html "$doc/share/doc/pplpy"
   '';
 
+  pythonImportsCheck = [ "ppl" ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH" ${python.interpreter} tests/runtests.py
+
+    runHook postCheck
+  '';
+
   passthru.tests = {
     inherit sage;
   };
