From: "Philippe Schaaf" <philippe.schaaf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-drawio-exporter: fix build
Date: Tue, 26 Aug 2025 11:22:33 +0000
Message-ID: <437084.patch.55dbe088f93f@nixpkgs.nixlore.dev>
In-Reply-To: <437084@nixpkgs.nixlore.dev>
References: <437084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437084/commits/55dbe088f93f468ee684146e5be2bd6d62ddcf56
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Philippe Schaaf <philippe.schaaf@secunet.com>
---
 .../mkdocs-swagger-ui-tag/default.nix              | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
index e3174f10b0ad..1e0726ccfe0e 100644
--- a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
+++ b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
@@ -1,10 +1,11 @@
 {
-  lib,
   beautifulsoup4,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
+  lib,
   mkdocs,
-  pathspec,
+  playwright,
   pytestCheckHook,
   pythonOlder,
 }:
@@ -12,7 +13,7 @@
 buildPythonPackage rec {
   pname = "mkdocs-swagger-ui-tag";
   version = "0.7.1";
-  format = "setuptools";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -24,12 +25,13 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    mkdocs
     beautifulsoup4
+    hatchling
+    mkdocs
   ];
 
   nativeCheckInputs = [
-    pathspec
+    playwright
     pytestCheckHook
   ];
 
@@ -40,6 +42,8 @@ buildPythonPackage rec {
     "test_material"
     "test_material_dark_scheme_name"
     "test_template"
+    "test_mkdocs_screenshot"
+    "test_no_console_errors"
   ];
 
   meta = with lib; {
