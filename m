From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/93] python3Packages.pydaikin: 2.18.4 -> 2.19.0
Date: Wed, 02 Sep 2026 20:39:56 +0000
Message-ID: <559280.patch.19add5d081cf@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/19add5d081cfa61cd7e04acee18ea8caa7565df1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fredrike/pydaikin/compare/v2.18.4...v2.19.0

Changelog: https://github.com/fredrike/pydaikin/releases/tag/v2.19.0
---
 pkgs/development/python-modules/pydaikin/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pydaikin/default.nix b/pkgs/development/python-modules/pydaikin/default.nix
index 0ec0c3384aa6..c36b3ae10f01 100644
--- a/pkgs/development/python-modules/pydaikin/default.nix
+++ b/pkgs/development/python-modules/pydaikin/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
-  netifaces,
+  psutil,
   pytest-asyncio,
   pytestCheckHook,
   urllib3,
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydaikin";
-  version = "2.18.4";
+  version = "2.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fredrike";
     repo = "pydaikin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FzkIL0ycI6SfDfAuXMZ/kkhkG5zuxl1FfGLOq+wqmiM=";
+    hash = "sha256-UY/pn8kCItUItehlfdbb5vA8wF8om90BgRYkYYYF2HE=";
   };
 
   __darwinAllowLocalNetworking = true;
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     aiohttp
-    netifaces
+    psutil
     urllib3
     tenacity
   ];
@@ -45,8 +45,7 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     # Failed: async def functions are not natively supported.
-    "test_power_sensors"
-    "test_device_factory"
+    "test_update_status_dry_comfort_offset"
   ];
 
   pythonImportsCheck = [ "pydaikin" ];
