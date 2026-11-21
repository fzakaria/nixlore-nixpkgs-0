From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python3Packages.pyatv: fix build with pytest 9.1
Date: Sat, 21 Nov 2026 22:08:55 +0000
Message-ID: <591501.patch.6fc6809defcc@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/6fc6809defcc0c41e87a16b88b12ba13a1ca4c44
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyatv/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyatv/default.nix b/pkgs/development/python-modules/pyatv/default.nix
index 498e3a6bc087..06cde04d6c34 100644
--- a/pkgs/development/python-modules/pyatv/default.nix
+++ b/pkgs/development/python-modules/pyatv/default.nix
@@ -16,8 +16,7 @@
   pytest-asyncio_0,
   pytest-httpserver,
   pytest-timeout,
-  pytestCheckHook,
-  pythonAtLeast,
+  pytest9_1CheckHook,
   requests,
   setuptools,
   srptools,
@@ -79,11 +78,14 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     deepdiff
     pyfakefs
-    (pytest-aiohttp.override { pytest-asyncio = pytest-asyncio_0; })
+    (pytest-aiohttp.override {
+      pytest-asyncio = pytest-asyncio_0;
+      pytestCheckHook = pytest9_1CheckHook;
+    })
     pytest-asyncio_0
     pytest-httpserver
     pytest-timeout
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin) [
