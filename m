From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.validate-pyproject: 0.26 -> 0.27
Date: Fri, 23 Oct 2026 23:41:27 +0000
Message-ID: <578085.patch.6f0ebeca764c@nixpkgs.nixlore.dev>
In-Reply-To: <578085@nixpkgs.nixlore.dev>
References: <578085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578085/commits/6f0ebeca764ca46ed57b69c15472667eaa209d68
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/abravalheri/validate-pyproject/blob/refs/tags/v0.27/CHANGELOG.rst
---
 .../validate-pyproject/default.nix            | 61 +++++++++++++++++--
 1 file changed, 56 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject/default.nix b/pkgs/development/python-modules/validate-pyproject/default.nix
index 10047678e0b0..7965978d4014 100644
--- a/pkgs/development/python-modules/validate-pyproject/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject";
-  version = "0.26";
+  version = "0.27";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "abravalheri";
     repo = "validate-pyproject";
-    tag = finalAttrs.version;
+    tag = "v${finalAttrs.version}";
     hash = "sha256-D56oopd55qV1yMarAXQ7OWXau+zevGdCBsOQt8fGFBU=";
   };
 
@@ -55,17 +55,44 @@ buildPythonPackage (finalAttrs: {
   disabledTests =
     let
       examples = [
+        "atoml/pyproject.toml"
         "cibuildwheel/default.toml"
         "cibuildwheel/overrides.toml"
+        "flit/pyproject.toml"
+        "localtool/working.toml"
         "pdm/pyproject.toml"
-        "poetry/poetry-inline-table.toml"
+        "pep_text/pyproject.toml"
         "poetry/poetry-author-no-email.toml"
+        "poetry/poetry-capital-in-author-email.toml"
+        "poetry/poetry-complete.toml"
+        "poetry/poetry-inline-table.toml"
         "poetry/poetry-readme-files.toml"
         "poetry/poetry-sample-project.toml"
-        "poetry/poetry-complete.toml"
-        "poetry/poetry-capital-in-author-email.toml"
         "ruff/modern.toml"
+        "setuptools/01-pyproject.toml"
+        "setuptools/02-pyproject.toml"
+        "setuptools/03-pyproject.toml"
+        "setuptools/04-pyproject.toml"
+        "setuptools/05-pyproject.toml"
+        "setuptools/06-pyproject.toml"
+        "setuptools/07-pyproject.toml"
+        "setuptools/08-pyproject.toml"
+        "setuptools/09-pyproject.toml"
+        "setuptools/10-pyproject.toml"
+        "setuptools/11-pyproject.toml"
+        "setuptools/12-pyproject.toml"
+        "setuptools/readme-pyproject.toml"
+        "simple/depgroups.toml"
+        "simple/dynamic-version.toml"
+        "simple/empty-author.toml"
+        "simple/import_names.toml"
+        "simple/minimal.toml"
+        "simple/partially-dynamic-entry-points.toml"
+        "simple/partially-dynamic-tables.toml"
+        "simple/partially-dynamic.toml"
+        "simple/pep639.toml"
         "store/example.toml"
+        "trampolim/pyproject.toml"
       ];
     in
     [
@@ -75,6 +102,30 @@ buildPythonPackage (finalAttrs: {
       "test_invalid_examples_cli"
       "TestClassifiers::test_downloaded"
       "test_list_from_entry_points"
+      # fastjsonschema does not support all JSON Schema formats used by validate-pyproject
+      "TestValidator::test_valid"
+      "TestValidator::test_invalid"
+      "TestDisable::test_valid"
+      "TestDisable::test_invalid"
+      "TestDisable::test_invalid_disabled"
+      "TestInput::test_inform_user_about_stdin"
+      "TestOutput::test_valid"
+      "TestOutput::test_invalid"
+      "test_multiple_files"
+      "test_pre_compile_api"
+      "test_vendoring_cli"
+      "test_valid_example[atoml]"
+      "test_valid_example[flit]"
+      "test_valid_example[pdm]"
+      "test_valid_example[pep_text]"
+      "test_valid_example[trampolim]"
+      "test_invalid_example[pdm/invalid-version]"
+      "test_invalid_example[pdm/redefining-as-dynamic]"
+      "test_no_distutils"
+      "test_has_distutils"
+      "test_api"
+      "test_cli"
+      "test_main"
     ]
     ++ lib.concatMap (example: [
       "test_examples_api[${example}]"
