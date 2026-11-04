From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bx-python: 0.14.0 -> 0.16.0
Date: Wed, 04 Nov 2026 09:33:39 +0000
Message-ID: <583121.patch.e0a0d6c13bbd@nixpkgs.nixlore.dev>
In-Reply-To: <583121@nixpkgs.nixlore.dev>
References: <583121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583121/commits/e0a0d6c13bbda4038f87df08952571f749ea83bb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bxlab/bx-python/compare/v0.14.0...v0.16.0

Changelog: https://github.com/bxlab/bx-python/releases/tag/v0.16.0
---
 .../python-modules/bx-python/default.nix      | 56 ++++++++++++-------
 1 file changed, 36 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/bx-python/default.nix b/pkgs/development/python-modules/bx-python/default.nix
index fce67e6cffba..2d83de5178a1 100644
--- a/pkgs/development/python-modules/bx-python/default.nix
+++ b/pkgs/development/python-modules/bx-python/default.nix
@@ -2,38 +2,46 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  numpy,
-  pyparsing,
+  python,
+
+  # build-system
   cython,
+  numpy,
+  setuptools,
+
+  # buildInputs
   zlib,
-  python-lzo,
+
+  # dependencies
+  pyparsing,
+
+  # tests
   pytestCheckHook,
-  setuptools,
-  oldest-supported-numpy,
+  python-lzo,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bx-python";
-  version = "0.14.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bxlab";
     repo = "bx-python";
-    tag = "v${version}";
-    hash = "sha256-WZjCPggAlC+L/SagC4TXJXNrFG85BmjO7FaV2GxrYYA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jSS5amnDy25oz9rKW5KFEqROYCdF0P30vtokxqwudIY=";
   };
 
+  # pytest-cython, which provides this option, isn't packaged
   postPatch = ''
-    # pytest-cython, which provides this option, isn't packaged
     substituteInPlace pytest.ini \
       --replace-fail "--doctest-cython" ""
   '';
 
   build-system = [
-    setuptools
     cython
-    oldest-supported-numpy
+    numpy
+    setuptools
   ];
 
   buildInputs = [ zlib ];
@@ -43,20 +51,28 @@ buildPythonPackage rec {
     pyparsing
   ];
 
+  pythonImportsCheck = [ "bx" ];
+
   nativeCheckInputs = [
-    python-lzo
     pytestCheckHook
+    python-lzo
   ];
 
+  # Upstream tests against an editable install: the in-tree `lib/bx` shadows the installed
+  # package, so copy the compiled extensions next to their sources.
   # https://github.com/bxlab/bx-python/issues/101
-  doCheck = false;
+  preCheck = ''
+    pushd $out/${python.sitePackages}
+    find bx -name "*.so" -exec cp --parents {} $OLDPWD/lib/ \;
+    popd
+  '';
 
   postInstall = ''
     cp -r scripts/* $out/bin
-
-    # This is a small hack; the test suite uses the scripts which need to
-    # be patched. Linking the patched scripts in $out back to the
-    # working directory allows the tests to run
+  ''
+  # This is a small hack; the test suite uses the scripts which need to be patched.
+  # Linking the patched scripts in $out back to the working directory allows the tests to run.
+  + ''
     rm -rf scripts
     ln -s $out/bin scripts
   '';
@@ -64,9 +80,9 @@ buildPythonPackage rec {
   meta = {
     description = "Tools for manipulating biological data, particularly multiple sequence alignments";
     homepage = "https://github.com/bxlab/bx-python";
-    changelog = "https://github.com/bxlab/bx-python/releases/tag/${src.tag}";
+    changelog = "https://github.com/bxlab/bx-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jbedo ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
