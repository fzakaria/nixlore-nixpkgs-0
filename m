From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.zigpy: 2.0.1 -> 2.1.0
Date: Wed, 05 Aug 2026 17:38:05 +0000
Message-ID: <549606.patch.6c086d7ab78a@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/6c086d7ab78a1af4465a8e57249a9fca168dda19
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zigpy/zigpy/releases/tag/2.1.0
---
 pkgs/development/python-modules/zigpy/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
index 887931780e31..dea7adf08bc7 100644
--- a/pkgs/development/python-modules/zigpy/default.nix
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -14,6 +14,7 @@
   jsonschema,
   pytest-asyncio,
   pytest-timeout,
+  pytest-xdist,
   pytestCheckHook,
   serialx,
   setuptools,
@@ -23,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zigpy";
-  version = "2.0.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy";
     tag = finalAttrs.version;
-    hash = "sha256-40znZSNqls+Z3Ikg/RFq0652O3d4ydGs33OMR8nn+Ns=";
+    hash = "sha256-zmgh+ihNgQMxGoWx3zQ+UWGh04IyXCQUfGf3ybJg3Sc=";
   };
 
   postPatch = ''
@@ -63,12 +64,11 @@ buildPythonPackage (finalAttrs: {
     freezegun
     pytest-asyncio
     pytest-timeout
+    pytest-xdist
     pytestCheckHook
   ];
 
   disabledTests = [
-    # assert quirked.quirk_metadata.quirk_location.endswith("zigpy/tests/test_quirks_v2.py]-line:104") is False
-    "test_quirks_v2"
     # (Race condition) AssertionError: assert 4 == 3
     "test_periodic_scan_priority"
   ];
@@ -77,8 +77,6 @@ buildPythonPackage (finalAttrs: {
     # Tests require network access
     "tests/ota/test_ota_image.py"
     "tests/ota/test_ota_providers.py"
-    # All tests fail to shutdown thread during teardown
-    "tests/ota/test_ota_matching.py"
   ];
 
   pythonImportsCheck = [
