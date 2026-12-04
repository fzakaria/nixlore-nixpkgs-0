From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlfluff: 4.5.0 -> 4.6.0
Date: Fri, 04 Dec 2026 09:13:42 +0000
Message-ID: <597430.patch.90328c05c955@nixpkgs.nixlore.dev>
In-Reply-To: <597430@nixpkgs.nixlore.dev>
References: <597430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597430/commits/90328c05c9553824995ab83e6b778a0e8396307e
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sqlfluff/sqlfluff/compare/4.5.0...4.6.0

Changelog: https://github.com/sqlfluff/sqlfluff/blob/4.6.0/CHANGELOG.md
---
 pkgs/by-name/sq/sqlfluff/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlfluff/package.nix b/pkgs/by-name/sq/sqlfluff/package.nix
index e9888a40f9c1..cbc5409b0f7f 100644
--- a/pkgs/by-name/sq/sqlfluff/package.nix
+++ b/pkgs/by-name/sq/sqlfluff/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sqlfluff";
-  version = "4.5.0";
+  version = "4.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sqlfluff";
     repo = "sqlfluff";
     tag = finalAttrs.version;
-    hash = "sha256-14oLCcH558F4TsvifXOrYDnMNS7LfX0yUW5+Sv/TEV8=";
+    hash = "sha256-bcqds4ztHF2eI3Bf+W7FHaP/raWMvfRFIkaKhzRKCQY=";
   };
 
   pythonRelaxDeps = [ "click" ];
@@ -55,6 +55,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "plugins/sqlfluff-templater-dbt"
     "test/core/plugin_test.py"
     "test/diff_quality_plugin_test.py"
+
   ];
 
   disabledTests = [
@@ -64,6 +65,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test__rules__std_file_dbt"
     # Assertion failure
     "test_html_with_external_css"
+    # Overwrties PYTHONPATH, dropping Nix-provided dependencies
+    "test_generator_imports_checkout_when_another_sqlfluff_is_on_path"
   ];
 
   pythonImportsCheck = [ "sqlfluff" ];
