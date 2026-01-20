From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xsdata: 25.7 -> 26.1
Date: Tue, 20 Jan 2026 16:01:39 +0000
Message-ID: <481988.patch.2d5119986466@nixpkgs.nixlore.dev>
In-Reply-To: <481988@nixpkgs.nixlore.dev>
References: <481988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481988/commits/2d5119986466a579f138ef560130fb28fe14a233
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tefra/xsdata/compare/v25.7...v26.1

Changelog: https://github.com/tefra/xsdata/blob/v26.1/CHANGES.md
---
 .../development/python-modules/xsdata/default.nix | 12 +++---------
 .../development/python-modules/xsdata/paths.patch | 15 ++++++++-------
 2 files changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/xsdata/default.nix b/pkgs/development/python-modules/xsdata/default.nix
index e991b6549619..ad02c2a20961 100644
--- a/pkgs/development/python-modules/xsdata/default.nix
+++ b/pkgs/development/python-modules/xsdata/default.nix
@@ -5,8 +5,6 @@
   replaceVars,
   ruff,
   click,
-  click-default-group,
-  docformatter,
   jinja2,
   toposort,
   typing-extensions,
@@ -18,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "xsdata";
-  version = "25.7";
+  version = "26.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tefra";
     repo = "xsdata";
     tag = "v${version}";
-    hash = "sha256-npwJlyUYjoYzvwaZZK4PIqhJmTeYGDDfc4T4/ODcx4c=";
+    hash = "sha256-cMXLRk74y+yHYyIQqlUcMZawNfMXa5L17qhVkTpgEsk=";
   };
 
   patches = [
@@ -46,8 +44,6 @@ buildPythonPackage rec {
   optional-dependencies = {
     cli = [
       click
-      click-default-group
-      docformatter
       jinja2
       toposort
     ];
@@ -58,9 +54,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
   ]
-  ++ optional-dependencies.cli
-  ++ optional-dependencies.lxml
-  ++ optional-dependencies.soap;
+  ++ lib.concatAttrValues optional-dependencies;
 
   disabledTestPaths = [ "tests/integration/benchmarks" ];
 
diff --git a/pkgs/development/python-modules/xsdata/paths.patch b/pkgs/development/python-modules/xsdata/paths.patch
index d80383fa31c8..9e63714eb185 100644
--- a/pkgs/development/python-modules/xsdata/paths.patch
+++ b/pkgs/development/python-modules/xsdata/paths.patch
@@ -1,21 +1,22 @@
 diff --git a/xsdata/formats/dataclass/generator.py b/xsdata/formats/dataclass/generator.py
-index f30196b1..b7934b3d 100644
+index b9f1b0e9..c1ed4c72 100644
 --- a/xsdata/formats/dataclass/generator.py
 +++ b/xsdata/formats/dataclass/generator.py
-@@ -240,14 +240,14 @@ class DataclassGenerator(AbstractGenerator):
-         """
+@@ -240,7 +240,7 @@ class DataclassGenerator(AbstractGenerator):
+         ruff_config = Path(__file__).parent.joinpath("ruff.toml")
          commands = [
              [
 -                "ruff",
 +                "@ruff@",
-                 "format",
+                 "check",
                  "--config",
-                 f"line-length={self.config.output.max_line_length}",
+                 str(ruff_config),
+@@ -252,7 +252,7 @@ class DataclassGenerator(AbstractGenerator):
                  *file_paths,
              ],
              [
 -                "ruff",
 +                "@ruff@",
-                 "check",
+                 "format",
                  "--config",
-                 f"line-length={self.config.output.max_line_length}",
+                 str(ruff_config),
