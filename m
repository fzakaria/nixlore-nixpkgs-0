From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.turbohtml: 1.13.1 -> 1.15.1
Date: Wed, 14 Oct 2026 21:40:33 +0000
Message-ID: <574158.patch.6fb712e26d6e@nixpkgs.nixlore.dev>
In-Reply-To: <574158@nixpkgs.nixlore.dev>
References: <574158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574158/commits/6fb712e26d6e2cbe7687ef8056860757aea8f2f9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/turbohtml/compare/1.13.1...1.15.1

Changelog: https://github.com/tox-dev/turbohtml/blob/1.15.1/docs/changelog.rst
---
 .../python-modules/turbohtml/default.nix        | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/turbohtml/default.nix b/pkgs/development/python-modules/turbohtml/default.nix
index 9bca7ec8e22f..aab3d7ddbb9d 100644
--- a/pkgs/development/python-modules/turbohtml/default.nix
+++ b/pkgs/development/python-modules/turbohtml/default.nix
@@ -1,7 +1,9 @@
 {
   buildPythonPackage,
+  coverage,
   docutils,
   fetchFromGitHub,
+  html5lib,
   httpx2,
   jinja2,
   lib,
@@ -14,6 +16,7 @@
   pytest-mock,
   pytestCheckHook,
   tenacity,
+  tinycss2,
 }:
 
 let
@@ -26,14 +29,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "turbohtml";
-  version = "1.13.1";
+  version = "1.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "turbohtml";
     tag = finalAttrs.version;
-    hash = "sha256-ztkdLZll4kbDFLw+ZDSjcsRw93ltPhHQFXHrWoq2ITM=";
+    hash = "sha256-9UttEgGVRTdgd4tPQ5cNBnTkqyFAgYn6v5YlSa52iDU=";
   };
 
   postPatch = ''
@@ -41,6 +44,9 @@ buildPythonPackage (finalAttrs: {
     ln -s ${html5lib-tests} tests/html5lib-tests
 
     patchShebangs tools
+
+    substituteInPlace pyproject.toml \
+      --replace-fail 'meson-python>=0.22.1' meson-python
   '';
 
   nativeBuildInputs = [
@@ -56,7 +62,9 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "turbohtml" ];
 
   nativeCheckInputs = [
+    coverage # imported in tests/test_fuzz_round_trip_cli.py
     docutils
+    html5lib
     httpx2
     jinja2
     pyperf
@@ -64,9 +72,14 @@ buildPythonPackage (finalAttrs: {
     pytest-mock
     pytestCheckHook
     tenacity
+    tinycss2
   ];
 
   disabledTestPaths = [
+    # tests modify $PYTHONPATH
+    "tests/test_fuzz_release_diff.py"
+    # requires building with `pypaBuildFlags = [ "-Csetup-args=-Dfuzzing=true" ]`
+    "tests/test_fuzz_self_test.py"
     # we cannot generate the version from git
     "tests/build/test_generate_version.py"
     # tests depend on submodules
