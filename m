From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiowithings: 3.1.6 -> 4.0.1
Date: Sun, 15 Nov 2026 02:28:48 +0000
Message-ID: <588444.patch.c640cb21a621@nixpkgs.nixlore.dev>
In-Reply-To: <588444@nixpkgs.nixlore.dev>
References: <588444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588444/commits/c640cb21a62108960385282e9c59bbed4d767516
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/joostlek/python-withings/releases/tag/v4.0.1
---
 .../python-modules/aiowithings/default.nix    | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/aiowithings/default.nix b/pkgs/development/python-modules/aiowithings/default.nix
index 76d29829c716..ae103e6ae3b4 100644
--- a/pkgs/development/python-modules/aiowithings/default.nix
+++ b/pkgs/development/python-modules/aiowithings/default.nix
@@ -1,10 +1,12 @@
 {
   lib,
   aiohttp,
+  aiointercept,
   aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
+  mashumaro,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
@@ -13,30 +15,32 @@
   yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiowithings";
-  version = "3.1.6";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-withings";
-    tag = "v${version}";
-    hash = "sha256-YC1rUyPXWbJ/xfUus5a7vw44gw7PIAdwhrUstXB/+nI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sBLrabScM8ccWbJLDETeU2ExdttWPLJI9z19Go+l4U8=";
   };
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
+  pythonRelaxDeps = [ "mashumaro" ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
+    mashumaro
     yarl
   ];
 
   nativeCheckInputs = [
+    aiointercept
     aioresponses
     pytest-asyncio
     pytest-cov-stub
@@ -72,8 +76,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module to interact with Withings";
     homepage = "https://github.com/joostlek/python-withings";
-    changelog = "https://github.com/joostlek/python-withings/releases/tag/v${version}";
+    changelog = "https://github.com/joostlek/python-withings/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
