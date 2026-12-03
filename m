From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.aiowithings: 3.1.6 -> 4.0.1
Date: Thu, 03 Dec 2026 01:24:42 +0000
Message-ID: <596878.patch.ccd5a433018b@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/ccd5a433018b0f3be2fb434157647dfdbfbd3e54
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joostlek/python-withings/compare/v3.1.6...v4.0.1

Changelog: https://github.com/joostlek/python-withings/releases/tag/v4.0.1
---
 .../python-modules/aiowithings/default.nix         | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aiowithings/default.nix b/pkgs/development/python-modules/aiowithings/default.nix
index 76d29829c716..550f89121119 100644
--- a/pkgs/development/python-modules/aiowithings/default.nix
+++ b/pkgs/development/python-modules/aiowithings/default.nix
@@ -1,10 +1,11 @@
 {
   lib,
   aiohttp,
-  aioresponses,
+  aiointercept,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
+  mashumaro,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
@@ -15,29 +16,30 @@
 
 buildPythonPackage rec {
   pname = "aiowithings";
-  version = "3.1.6";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-withings";
     tag = "v${version}";
-    hash = "sha256-YC1rUyPXWbJ/xfUus5a7vw44gw7PIAdwhrUstXB/+nI=";
+    hash = "sha256-sBLrabScM8ccWbJLDETeU2ExdttWPLJI9z19Go+l4U8=";
   };
 
   nativeBuildInputs = [
     pyprojectVersionPatchHook
   ];
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
+    mashumaro
     yarl
   ];
 
   nativeCheckInputs = [
-    aioresponses
+    aiointercept
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
