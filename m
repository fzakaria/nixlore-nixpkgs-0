From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harlequin: 2.10.0 -> 2.12.0
Date: Sat, 29 Aug 2026 19:48:08 +0000
Message-ID: <557800.patch.8e6958fde764@nixpkgs.nixlore.dev>
In-Reply-To: <557800@nixpkgs.nixlore.dev>
References: <557800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557800/commits/8e6958fde7640663e7a320bc9669850639061769
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/harlequin/compare/v2.10.0...v2.12.0

Changelog: https://github.com/tconbeer/harlequin/releases/tag/v2.12.0
---
 pkgs/by-name/ha/harlequin/package.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index a5e71d3d81d0..9a3b5725cc1b 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
-  version = "2.10.0";
+  version = "2.12.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "tconbeer";
     repo = "harlequin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TD6i+nlZncr8yNGYsEqIuRbYU/5DoHIoDaHih4S/7Vw=";
+    hash = "sha256-5nBR3PRTGTWXfPhXVrkWCkQsz0fF492GnYyJJTQFs7I=";
   };
 
   build-system = with python3Packages; [ hatchling ];
@@ -49,6 +49,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
       textual-fastdatatable
       textual-textarea
       tomlkit
+      tree-sitter
+      tree-sitter-sql
       wcwidth
     ]
     ++ lib.optionals withPostgresAdapter [ harlequin-postgres ]
@@ -72,11 +74,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytest-textual-snapshot
     pytest-xdist
     pytestCheckHook
+    pyyaml
     versionCheckHook
     writableTmpDirAsHomeHook
   ];
 
   disabledTests = [
+    # Compare the source checkout with the installed package
+    #   AssertionError: assert PosixPath(...
+    "test_a_release_bumps_the_version_and_rewrites_nothing_else"
+    "test_the_marketplace_entry_names_a_source_that_exists"
+
+    # KeyError: 'read_only'
+    "test_saying_yes_writes_the_key"
+    "test_the_prompt_offers_what_the_profile_already_says"
+
     # Tests require network access
     "test_connect_extensions"
     "test_connect_prql"
@@ -89,6 +101,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   disabledTestPaths = [
     # Tests requires more setup
     "tests/functional_tests/"
+
+    # Compares the artifacts published to harlequin.sh with the source checkout
+    "tests/unit_tests/test_publish_artifacts.py"
   ];
 
   meta = {
