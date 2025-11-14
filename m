From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weasel: 0.4.1 -> 0.4.3
Date: Fri, 14 Nov 2025 22:33:46 +0000
Message-ID: <461738.patch.a77c8c76aec5@nixpkgs.nixlore.dev>
In-Reply-To: <461738@nixpkgs.nixlore.dev>
References: <461738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461738/commits/a77c8c76aec5c6ea91d8ba3d3238ee2098efb7d2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/explosion/weasel/compare/v0.4.1...release-v0.4.3

Changelog:
https://github.com/explosion/weasel/releases/tag/release-v0.4.3
---
 .../python-modules/weasel/default.nix         | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/weasel/default.nix b/pkgs/development/python-modules/weasel/default.nix
index 06a2db7b0795..aedf6e86ea44 100644
--- a/pkgs/development/python-modules/weasel/default.nix
+++ b/pkgs/development/python-modules/weasel/default.nix
@@ -14,7 +14,7 @@
   requests,
   smart-open,
   srsly,
-  typer,
+  typer-slim,
   wasabi,
 
   # tests
@@ -23,22 +23,16 @@
 
 buildPythonPackage rec {
   pname = "weasel";
-  version = "0.4.1";
+  version = "0.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "weasel";
-    tag = "v${version}";
-    hash = "sha256-gXPHEoEY0qKcpAtqHlUw5c43/6hKseCx+vBNzEXFF2A=";
+    tag = "release-v${version}";
+    hash = "sha256-Xd7cJlUi/a8gwtnuO9wqZiHT1xVMbp6V6Ha+Kyr4tFE=";
   };
 
-  pythonRelaxDeps = [
-    "cloudpathlib"
-    "smart-open"
-    "typer"
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -49,7 +43,7 @@ buildPythonPackage rec {
     requests
     smart-open
     srsly
-    typer
+    typer-slim
     wasabi
   ];
 
@@ -60,7 +54,7 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # This test requires internet access
+    # These tests require internet access
     "test_project_assets"
     "test_project_git_dir_asset"
     "test_project_git_file_asset"
@@ -69,7 +63,7 @@ buildPythonPackage rec {
   meta = {
     description = "Small and easy workflow system";
     homepage = "https://github.com/explosion/weasel/";
-    changelog = "https://github.com/explosion/weasel/releases/tag/v${version}";
+    changelog = "https://github.com/explosion/weasel/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "weasel";
