From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.turbohtml: 1.15.10 -> 1.16.3
Date: Wed, 18 Nov 2026 02:48:25 +0000
Message-ID: <589732.patch.9c3b279629f2@nixpkgs.nixlore.dev>
In-Reply-To: <589732@nixpkgs.nixlore.dev>
References: <589732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589732/commits/9c3b279629f275cda53f7457ac8c95f8ab18c27f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/turbohtml/compare/1.15.10...1.16.3

Changelog: https://github.com/tox-dev/turbohtml/blob/1.16.3/docs/changelog.rst
---
 .../python-modules/turbohtml/default.nix      | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/turbohtml/default.nix b/pkgs/development/python-modules/turbohtml/default.nix
index c0cd403f9476..cfc82ce14f18 100644
--- a/pkgs/development/python-modules/turbohtml/default.nix
+++ b/pkgs/development/python-modules/turbohtml/default.nix
@@ -15,6 +15,7 @@
   pytest-codspeed,
   pytest-mock,
   pytestCheckHook,
+  python-sbom,
   tenacity,
   tinycss2,
 }:
@@ -29,14 +30,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "turbohtml";
-  version = "1.15.10";
+  version = "1.16.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "turbohtml";
     tag = finalAttrs.version;
-    hash = "sha256-LWc0DMrK/JTsBZnDfhR54xL33fRmcIz45qAnTxAyQNA=";
+    hash = "sha256-gvkHxP1+XSCwxhu7SmkAC6WxRrjrbmroCdzYYdNtaqc=";
   };
 
   postPatch = ''
@@ -46,8 +47,7 @@ buildPythonPackage (finalAttrs: {
     patchShebangs tools
 
     substituteInPlace pyproject.toml \
-      --replace-fail "\"patchelf>=0.11; sys_platform=='linux'\"," "" \
-      --replace-fail 'meson-python>=0.22.1' meson-python
+      --replace-fail "\"patchelf>=0.11; sys_platform=='linux'\"," ""
   '';
 
   nativeBuildInputs = [
@@ -58,6 +58,7 @@ buildPythonPackage (finalAttrs: {
     meson
     meson-python
     ninja
+    python-sbom
   ];
 
   pythonImportsCheck = [ "turbohtml" ];
@@ -79,15 +80,23 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # tests modify $PYTHONPATH
     "tests/test_fuzz_release_diff.py"
-    # requires building with `pypaBuildFlags = [ "-Csetup-args=-Dfuzzing=true" ]`
-    "tests/test_fuzz_self_test.py"
     # we cannot generate the version from git
     "tests/build/test_generate_version.py"
     # tests depend on submodules
+    "tests/_html/url/test_idna.py"
     "tests/conformance"
     "tests/url/test_idna.py"
   ];
 
+  disabledTests = [
+    # tests expect turbohtml to be imported from src
+    "test_reachability_cli"
+    "test_reachability_matches_path_suffix_only"
+    "test_reachability_target_functions_follow_registry"
+    "test_reachability_unreached_names_zero_coverage"
+    "test_reachability_uses_public_function_source"
+  ];
+
   meta = {
     changelog = "https://github.com/tox-dev/turbohtml/blob/${finalAttrs.src.tag}/docs/changelog.rst";
     description = "Fast, fully typed HTML toolkit for Python, powered by a C-accelerated core";
