From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.zigpy: 0.88.0 -> 0.90.0
Date: Wed, 07 Jan 2026 11:50:28 +0000
Message-ID: <477715.patch.88147f36ca4d@nixpkgs.nixlore.dev>
In-Reply-To: <477715@nixpkgs.nixlore.dev>
References: <477715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477715/commits/88147f36ca4d40e4ec5d5b8840cfb0e5511c2926
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/zigpy/compare/0.88.0...0.90.0

Changelog: https://github.com/zigpy/zigpy/releases/tag/0.90.0
---
 pkgs/development/python-modules/zigpy/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
index b6975018854a..d8c427ed4cda 100644
--- a/pkgs/development/python-modules/zigpy/default.nix
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -10,6 +10,7 @@
   crccheck,
   cryptography,
   fetchFromGitHub,
+  filelock,
   freezegun,
   frozendict,
   jsonschema,
@@ -25,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "zigpy";
-  version = "0.88.0";
+  version = "0.90.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy";
     tag = version;
-    hash = "sha256-jYhanzekQIIBSqoB/8sToKOhAS/Cicx5OJ83XxWTp7E=";
+    hash = "sha256-HTQ9azIXnNkNM+s7w0oerDf9+RcCO8DF9+kL9Uzevyk=";
   };
 
   postPatch = ''
@@ -59,6 +60,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     aioresponses
+    filelock
     freezegun
     pytest-asyncio_0
     pytest-timeout
@@ -68,13 +70,11 @@ buildPythonPackage rec {
   disabledTests = [
     # assert quirked.quirk_metadata.quirk_location.endswith("zigpy/tests/test_quirks_v2.py]-line:104") is False
     "test_quirks_v2"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
-    "test_periodic_scan_priority"
   ];
 
   disabledTestPaths = [
     # Tests require network access
+    "tests/ota/test_ota_image.py"
     "tests/ota/test_ota_providers.py"
     # All tests fail to shutdown thread during teardown
     "tests/ota/test_ota_matching.py"
