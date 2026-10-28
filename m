From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lavacli: add versionCheckHook, use python3Packages
Date: Wed, 28 Oct 2026 13:52:14 +0000
Message-ID: <580065.patch.57d8210fe67d@nixpkgs.nixlore.dev>
In-Reply-To: <580065@nixpkgs.nixlore.dev>
References: <580065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580065/commits/57d8210fe67d7cf45e49d3c48333f7cf663db33e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/la/lavacli/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/la/lavacli/package.nix b/pkgs/by-name/la/lavacli/package.nix
index 72eddcb6fc2c..7ad749a76a22 100644
--- a/pkgs/by-name/la/lavacli/package.nix
+++ b/pkgs/by-name/la/lavacli/package.nix
@@ -1,10 +1,11 @@
 {
   lib,
   fetchFromGitLab,
-  python3,
+  python3Packages,
+  versionCheckHook,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "lavacli";
   version = "3.1.0";
   pyproject = true;
@@ -16,11 +17,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-llvJGiUWeXuwia7KkeQgGBunFMNuNughYAEj7KTlIjM=";
   };
 
-  build-system = with python3.pkgs; [
+  build-system = with python3Packages; [
     setuptools
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     aiohttp
     jinja2
     requests
@@ -28,9 +29,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     voluptuous
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     pyzmq
+    versionCheckHook
   ];
 
   meta = {
