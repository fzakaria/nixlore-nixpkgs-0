From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.uiprotect: 23.0.1 -> 25.0.0
Date: Fri, 06 Nov 2026 01:24:55 +0000
Message-ID: <583840.patch.ff393b387a19@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/ff393b387a19698ccc5a24845a95c49f75005f54
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uilibs/uiprotect/compare/v23.0.1...v25.0.0

Changelog: https://github.com/uilibs/uiprotect/blob/v25.0.0/CHANGELOG.md
---
 .../python-modules/uiprotect/default.nix      | 23 ++++++++-----------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index dc28f55f7160..413a2f5a4db8 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -9,26 +9,21 @@
   # dependencies
   aiofiles,
   aiohttp,
-  aiozoneinfo,
   av,
   convertertools,
-  dateparser,
   orjson,
   packaging,
   pillow,
   platformdirs,
   propcache,
   pydantic,
-  pydantic-extra-types,
-  pyjwt,
   rich,
   typer,
   yarl,
 
   # tests
-  aiosqlite,
-  asttokens,
   ffmpeg,
+  jsonschema,
   pytest-asyncio,
   pytest-benchmark,
   pytest-cov-stub,
@@ -39,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uiprotect";
-  version = "23.0.1";
+  version = "25.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xpp55ROfErXDk/+rbowGTEHvl6DTbTToC0b0GwNyGvg=";
+    hash = "sha256-2WRAVqhkAw5uX+icjT9fOD0hFe/zEjomk7qZmdXiKDY=";
   };
 
   build-system = [ poetry-core ];
@@ -65,27 +60,22 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiofiles
     aiohttp
-    aiozoneinfo
     av
     convertertools
-    dateparser
     orjson
     packaging
     pillow
     platformdirs
     propcache
     pydantic
-    pydantic-extra-types
-    pyjwt
     rich
     typer
     yarl
   ];
 
   nativeCheckInputs = [
-    aiosqlite
-    asttokens
     ffmpeg # Required for command ffprobe
+    jsonschema
     pytest-asyncio
     pytest-benchmark
     pytest-cov-stub
@@ -96,6 +86,11 @@ buildPythonPackage (finalAttrs: {
 
   pytestFlags = [ "--benchmark-disable" ];
 
+  disabledTests = [
+    # not useful in nix packaging
+    "test_import_skips_optional_test_util_dependencies"
+  ];
+
   pythonImportsCheck = [ "uiprotect" ];
 
   meta = {
