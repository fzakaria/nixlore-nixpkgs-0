From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.afsapi: 1.0.1 -> 1.0.2
Date: Wed, 05 Aug 2026 17:37:08 +0000
Message-ID: <549606.patch.da894e35f577@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/da894e35f577d36b7b040e1628ee8f2ad6112d38
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wlcrs/python-afsapi/releases/tag/1.0.2
---
 .../python-modules/afsapi/default.nix            | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/afsapi/default.nix b/pkgs/development/python-modules/afsapi/default.nix
index 826b3608a16d..5f5b80b2bc2a 100644
--- a/pkgs/development/python-modules/afsapi/default.nix
+++ b/pkgs/development/python-modules/afsapi/default.nix
@@ -6,7 +6,8 @@
   hatchling,
   hatch-vcs,
   defusedxml,
-  pytest-aiohttp,
+  pytest-asyncio,
+  pytest-vcr,
   pytestCheckHook,
 }:
 
@@ -32,14 +33,19 @@ buildPythonPackage (finalAttrs: {
     defusedxml
   ];
 
-  doCheck = false; # Failed: async def functions are not natively supported.
-
   nativeCheckInputs = [
-    pytest-aiohttp
+    pytest-asyncio
+    pytest-vcr
     pytestCheckHook
   ];
 
-  enabledTestPaths = [ "async_tests.py" ];
+  disabledTestPaths = [
+    # Failed: async def functions are not natively supported.
+    "async_tests.py"
+    # requires local device
+    "tests/test_device_recordings.py"
+    "tests/test_device_recordings_write.py"
+  ];
 
   pythonImportsCheck = [ "afsapi" ];
 
