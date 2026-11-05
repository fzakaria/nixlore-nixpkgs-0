From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.knowit: 0.6.1 -> 0.7.1
Date: Thu, 05 Nov 2026 14:57:56 +0000
Message-ID: <583651.patch.578bbd7304fe@nixpkgs.nixlore.dev>
In-Reply-To: <583651@nixpkgs.nixlore.dev>
References: <583651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583651/commits/578bbd7304fe8116eac75d0eb984ec006f57a9d0
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ratoaq2/knowit/releases/tag/0.7.1
---
 pkgs/development/python-modules/knowit/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/knowit/default.nix b/pkgs/development/python-modules/knowit/default.nix
index 7f3bcd9ae8eb..7962a7679521 100644
--- a/pkgs/development/python-modules/knowit/default.nix
+++ b/pkgs/development/python-modules/knowit/default.nix
@@ -5,7 +5,7 @@
   fetchzip,
 
   # build-system
-  poetry-core,
+  hatchling,
 
   # dependencies
   babelfish,
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "knowit";
-  version = "0.6.1";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "knowit";
     tag = finalAttrs.version;
-    hash = "sha256-krrAeroM1eQZXi2onV4FdrKIQdPLkZS+/ypyY0Kc+Pw=";
+    hash = "sha256-XH3+oxFqx3FcKtXwCPXJJZqWNYeMmO14IuDRF2fx3Wc=";
   };
 
   matroska_test_zip = fetchzip {
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
     cp ${finalAttrs.matroska_test_zip}/*.mkv tests/data/videos/
   '';
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     babelfish
@@ -72,6 +72,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "knowit" ];
 
+  disabledTests = [
+    # not a git repo
+    "test_check_knowledge"
+  ];
+
   meta = {
     description = "Extract metadata from media files";
     homepage = "https://github.com/ratoaq2/knowit";
