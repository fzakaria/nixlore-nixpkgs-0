From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] style50: 2.11.0 -> 3.0.0
Date: Thu, 04 Jun 2026 00:15:28 +0000
Message-ID: <527796.patch.ba64ff960460@nixpkgs.nixlore.dev>
In-Reply-To: <527796@nixpkgs.nixlore.dev>
References: <527796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527796/commits/ba64ff9604600267e4896ec77c5a135185ae2314
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cs50/style50/releases/tag/v3.0.0

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/st/style50/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/style50/package.nix b/pkgs/by-name/st/style50/package.nix
index f9397b5b806b..f6e55ca2f248 100644
--- a/pkgs/by-name/st/style50/package.nix
+++ b/pkgs/by-name/st/style50/package.nix
@@ -2,20 +2,21 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  djhtml,
   libclang,
   versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "style50";
-  version = "2.11.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cs50";
     repo = "style50";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-THmxq69peJwT3XQKEpT+ooBYaDDkn1HHGVH5rvM/FF8=";
+    hash = "sha256-D2ucfVVGZFzmcAUyOfu97QJ8x9pzRo1hYrwZlV8MRN8=";
   };
 
   build-system = [
@@ -24,11 +25,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dependencies = with python3Packages; [
     autopep8
+    cssbeautifier
+    djhtml
     icdiff
     jinja2
     jsbeautifier
     pycodestyle
     python-magic
+    sqlparse
     termcolor
   ];
 
@@ -50,9 +54,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "style50" ];
 
-  nativeCheckInputs = [ versionCheckHook ];
-
-  # no python tests
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    versionCheckHook
+  ];
 
   meta = {
     description = "Tool for checking code against the CS50 style guide";
