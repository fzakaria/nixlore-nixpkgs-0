From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.mdformat-gfm: 0.3.6 -> 1.0.0
Date: Sat, 24 Jan 2026 23:53:32 +0000
Message-ID: <483504.patch.4e9c0c4f3f4b@nixpkgs.nixlore.dev>
In-Reply-To: <483504@nixpkgs.nixlore.dev>
References: <483504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483504/commits/4e9c0c4f3f4b9abca947dbe7aee1b1e6be9261e6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hukkin/mdformat-gfm/compare/0.3.6...1.0.0
---
 .../python-modules/mdformat-gfm/default.nix   | 36 ++++++++++---------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-gfm/default.nix b/pkgs/development/python-modules/mdformat-gfm/default.nix
index 440915bbd91d..1e5afc0290f4 100644
--- a/pkgs/development/python-modules/mdformat-gfm/default.nix
+++ b/pkgs/development/python-modules/mdformat-gfm/default.nix
@@ -2,53 +2,55 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  linkify-it-py,
+
+  # build-system
+  flit-core,
+
+  # dependencies
   markdown-it-py,
   mdformat,
-  mdformat-tables,
   mdit-py-plugins,
-  poetry-core,
+  wcwidth,
+
+  # tests
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mdformat-gfm";
-  version = "0.3.6";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hukkin";
     repo = "mdformat-gfm";
-    tag = version;
-    hash = "sha256-c1jJwyTL8IgQnIAJFoPSuJ8VEYgnQ4slZyV0bHlUHLQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-Vijt5P3KRL4jkU8AI2lAsJkvFne/l3utUkjHUs8PQHI=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [
+    flit-core
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     markdown-it-py
     mdformat
-    mdformat-tables
     mdit-py-plugins
-    linkify-it-py
+    wcwidth
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [
-    "test_default_style__api"
-    "test_default_style__cli"
-  ];
-
   pythonImportsCheck = [ "mdformat_gfm" ];
 
   meta = {
     description = "Mdformat plugin for GitHub Flavored Markdown compatibility";
     homepage = "https://github.com/hukkin/mdformat-gfm";
+    changelog = "https://github.com/hukkin/mdformat-gfm/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       aldoborrero
       polarmutex
     ];
   };
-}
+})
