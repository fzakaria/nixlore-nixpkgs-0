From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sqlfmt: 0.30.0 -> 0.31.0
Date: Mon, 03 Aug 2026 19:39:57 +0000
Message-ID: <548913.patch.026f2821e6b4@nixpkgs.nixlore.dev>
In-Reply-To: <548913@nixpkgs.nixlore.dev>
References: <548913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548913/commits/026f2821e6b41520fe85fbe2ae459e1a6180571b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/sqlfmt/compare/v0.30.0...v0.31.0

Changelog: https://github.com/tconbeer/sqlfmt/blob/v0.31.0/CHANGELOG.md
---
 .../python-modules/sqlfmt/default.nix            | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
index 05432ca9b957..68cda3e0e04d 100644
--- a/pkgs/development/python-modules/sqlfmt/default.nix
+++ b/pkgs/development/python-modules/sqlfmt/default.nix
@@ -26,20 +26,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sqlfmt";
-  version = "0.30.0";
+  version = "0.31.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tconbeer";
     repo = "sqlfmt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/8BTH2nuqO+du6PsTPB59L21HvvAIZKDcG1kV9XHxsg=";
+    hash = "sha256-nbgLzeMOXgiXtvV/XHu1I0LkwwaTrzj8ga6EtoZuvRk=";
   };
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [ "click" ];
-
   dependencies = [
     click
     jinja2
@@ -61,13 +60,10 @@ buildPythonPackage (finalAttrs: {
     versionCheckHook
     writableTmpDirAsHomeHook
   ]
-  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-  disabledTestPaths = [
-    # TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr'
-    "tests/functional_tests/test_end_to_end.py"
-    "tests/unit_tests/test_cli.py"
-  ];
+  # importlib.metadata.PackageNotFoundError: No package metadata was found for sqlfmt
+  dontCheckPythonMetadata = true;
 
   meta = {
     description = "Formatter for dbt SQL files";
