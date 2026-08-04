From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] babeldoc: 0.5.22 -> 0.6.4
Date: Tue, 04 Aug 2026 07:52:45 +0000
Message-ID: <549055.patch.64dbb96f60d8@nixpkgs.nixlore.dev>
In-Reply-To: <549055@nixpkgs.nixlore.dev>
References: <549055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549055/commits/64dbb96f60d89d992b55cecb8b26ddfc99217058
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/funstory-ai/BabelDOC/compare/v0.5.22...v0.6.4

Changelog: https://github.com/funstory-ai/BabelDOC/releases/tag/v0.6.4
---
 pkgs/by-name/ba/babeldoc/package.nix | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ba/babeldoc/package.nix b/pkgs/by-name/ba/babeldoc/package.nix
index e2b9ed608e55..c8605f1100e3 100644
--- a/pkgs/by-name/ba/babeldoc/package.nix
+++ b/pkgs/by-name/ba/babeldoc/package.nix
@@ -1,34 +1,29 @@
 {
   lib,
-  python3Packages,
+  python313Packages,
   fetchFromGitHub,
-  fetchpatch2,
-  writableTmpDirAsHomeHook,
   versionCheckHook,
 }:
 
+let
+  python3Packages = python313Packages;
+in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "babeldoc";
-  version = "0.5.22";
+  version = "0.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "funstory-ai";
     repo = "BabelDOC";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ArLTv5AjpUdbsN8bQs03ATwg5ugXetld2FmHhicU8OE=";
+    hash = "sha256-eYCIXMYOJPGReDFkFdxgrhpkAG/pA14v3Si+5unfXz4=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "rename-python-levenshtein-to-levenshtein";
-      url = "https://github.com/funstory-ai/BabelDOC/pull/542.patch?full_index=1";
-      hash = "sha256-rjXhKVFivkJo54WdYiihqB3lrlu4YEwVZZkE4WBatWs=";
-    })
+  build-system = with python3Packages; [
+    hatchling
   ];
 
-  build-system = with python3Packages; [ hatchling ];
-
   dependencies =
     with python3Packages;
     [
@@ -72,12 +67,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "babeldoc" ];
 
+  # Upstream dropped its test suite in 0.6.0
   nativeCheckInputs = [
-    writableTmpDirAsHomeHook
-    python3Packages.pytestCheckHook
     versionCheckHook
   ];
-  versionCheckKeepEnvironment = "HOME";
 
   meta = {
     description = "PDF scientific paper translation and bilingual comparison library";
