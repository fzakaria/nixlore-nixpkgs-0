From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] harlequin: 2.6.0 -> 2.8.1
Date: Wed, 05 Aug 2026 21:36:55 +0000
Message-ID: <549681.patch.0305fe5c7b9f@nixpkgs.nixlore.dev>
In-Reply-To: <549681@nixpkgs.nixlore.dev>
References: <549681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549681/commits/0305fe5c7b9f59a927a4473be25755b01e16e30a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/harlequin/compare/v2.6.0...v2.8.1

Changelog: https://github.com/tconbeer/harlequin/releases/tag/v2.8.1
---
 pkgs/by-name/ha/harlequin/package.nix | 52 +++++++--------------------
 1 file changed, 13 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 4ccfc4385d78..6e6fea53ad75 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   nix-update-script,
   glibcLocales,
@@ -11,60 +11,36 @@
   withBigQueryAdapter ? true,
 }:
 
-let
-  python = python3.override {
-    packageOverrides = _final: prev: {
-      # throws a runtime error with textual 8.2.5:
-      # KeyError: 'textual-ansi'
-      textual = prev.textual.overridePythonAttrs (old: rec {
-        version = "8.2.4";
-        src = old.src.override {
-          tag = "v${version}";
-          hash = "sha256-827cm9pcj1o1FYeaoWKCJ6dEyXeDop4kYd205cySTfg=";
-        };
-      });
-    };
-  };
-  python3Packages = python.pkgs;
-in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
-  version = "2.6.0";
+  version = "2.8.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tconbeer";
     repo = "harlequin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jZGQ6t6djiKK9B+R8TYMPwXKkLPk7Z+dXuUcVQuZMfU=";
+    hash = "sha256-gDK+QpAJzyjIBH1YcoYy7CXSy8yn0OxAc2V1jI/DAUs=";
   };
 
-  pythonRelaxDeps = [
-    "click"
-    "numpy"
-    "pyarrow"
-    "questionary"
-    "rich-click"
-    "textual"
-    "tomlkit"
-    "tree-sitter"
-    "tree-sitter-sql"
-  ];
-
   build-system = with python3Packages; [ hatchling ];
 
   nativeBuildInputs = [ glibcLocales ];
 
+  pythonRelaxDeps = [
+    "questionary"
+    "tomlkit"
+  ];
   dependencies =
     with python3Packages;
     [
       click
       duckdb
-      importlib-metadata
-      numpy
-      packaging
+      pandas
       platformdirs
       pyarrow
+      pyperclip
       questionary
       rich-click
       sqlfmt
@@ -72,7 +48,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       textual-fastdatatable
       textual-textarea
       tomlkit
-      tree-sitter-sql
+      wcwidth
     ]
     ++ lib.optionals withPostgresAdapter [ harlequin-postgres ]
     ++ lib.optionals withBigQueryAdapter [ harlequin-bigquery ];
@@ -89,7 +65,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   };
 
   nativeCheckInputs = with python3Packages; [
+    flaky
     pytest-asyncio
+    pytest-textual-snapshot
     pytest-xdist
     pytestCheckHook
     versionCheckHook
@@ -100,10 +78,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # Tests require network access
     "test_connect_extensions"
     "test_connect_prql"
-
-    # Broken since click was updated to 8.2.1 in https://github.com/NixOS/nixpkgs/pull/448189
-    # AssertionError
-    "test_bad_adapter_opt"
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
     # Test incorrectly tries to load a dylib/so compiled for x86_64
