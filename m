From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohttp-sse: backport patch for pytest-asyncio 1.0 compat
Date: Fri, 10 Oct 2025 15:16:47 +0000
Message-ID: <450703.patch.41511c92fd25@nixpkgs.nixlore.dev>
In-Reply-To: <450703@nixpkgs.nixlore.dev>
References: <450703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450703/commits/41511c92fd2592b4ea6127c599e39748a47c1ef7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohttp-sse/default.nix          | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-sse/default.nix b/pkgs/development/python-modules/aiohttp-sse/default.nix
index ec7f64216c64..2db3993b8f7f 100644
--- a/pkgs/development/python-modules/aiohttp-sse/default.nix
+++ b/pkgs/development/python-modules/aiohttp-sse/default.nix
@@ -2,9 +2,9 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   lib,
   pytest-aiohttp,
-  pytest-asyncio_0,
   pytest-cov-stub,
   pytestCheckHook,
   setuptools,
@@ -22,6 +22,14 @@ buildPythonPackage rec {
     hash = "sha256-iCjWuECUQukCtlQPjztEwawqSzd3LvvWRGXnhZem22w=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "pytest-asyncio-compat.patch";
+      url = "https://github.com/aio-libs/aiohttp-sse/commit/22c8041f5f737f76bdba2f2fded58abacf04c913.patch";
+      hash = "sha256-CZjXgDKbm3XmS0tn3MGZMnZ84ZLt4o6v9boAYXYa6A4=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -31,8 +39,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "aiohttp_sse" ];
 
   nativeCheckInputs = [
-    (pytest-aiohttp.override { pytest-asyncio = pytest-asyncio_0; })
-    pytest-asyncio_0
+    pytest-aiohttp
     pytest-cov-stub
     pytestCheckHook
   ];
