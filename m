From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypaperless: 5.2.3 -> 6.0.0
Date: Mon, 03 Aug 2026 20:32:08 +0000
Message-ID: <548919.patch.184d6c652de6@nixpkgs.nixlore.dev>
In-Reply-To: <548919@nixpkgs.nixlore.dev>
References: <548919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548919/commits/184d6c652de61c93696e5c7b369012a2630be523
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tb1337/paperless-api/compare/v5.2.3...v6.0.0

Changelog: https://github.com/tb1337/paperless-api/releases/tag/v6.0.0
---
 .../python-modules/pypaperless/default.nix    | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pypaperless/default.nix b/pkgs/development/python-modules/pypaperless/default.nix
index 40fa1cc01c05..e51749ca5dc3 100644
--- a/pkgs/development/python-modules/pypaperless/default.nix
+++ b/pkgs/development/python-modules/pypaperless/default.nix
@@ -1,27 +1,28 @@
 {
-  aiohttp,
-  aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  httpx,
   lib,
+  pydantic,
+  pydantic-settings,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
+  pytest-httpx,
   pytestCheckHook,
-  yarl,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pypaperless";
-  version = "5.2.3";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tb1337";
     repo = "paperless-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G40x/3bb3h49eynwYCoJPeBLmX1Ty+mq3AGQoBAiZOA=";
+    hash = "sha256-TlukfZkoM25XWwWoj5zxjBmglHO8D9TPJPiSN2ea00U=";
   };
 
   nativeBuildInputs = [
@@ -30,17 +31,22 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
+  pythonRelaxDeps = [
+    "pydantic-settings"
+  ];
+
   dependencies = [
-    aiohttp
-    yarl
+    httpx
+    pydantic
+    pydantic-settings
   ];
 
   pythonImportsCheck = [ "pypaperless" ];
 
   nativeCheckInputs = [
-    aioresponses
     pytest-asyncio
     pytest-cov-stub
+    pytest-httpx
     pytestCheckHook
   ];
 
