From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.flet: fix build
Date: Tue, 10 Feb 2026 12:22:05 +0000
Message-ID: <489062.patch.d6f5353ebdff@nixpkgs.nixlore.dev>
In-Reply-To: <489062@nixpkgs.nixlore.dev>
References: <489062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489062/commits/d6f5353ebdff56e4545b3df3bf009f8b41fed92b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flet/default.nix           | 26 ++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index c7e2775fe153..bf6e8766a235 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -5,7 +5,9 @@
 
   # build-system
   poetry-core,
+  setuptools,
   pytestCheckHook,
+  pytest-asyncio,
 
   # propagates
   fastapi,
@@ -19,6 +21,10 @@
   watchdog,
   websocket-client,
   websockets,
+  msgpack,
+  numpy,
+  pillow,
+  scikit-image,
 }:
 
 buildPythonPackage rec {
@@ -28,9 +34,15 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/sdk/python/packages/flet";
 
-  build-system = [ poetry-core ];
+  build-system = [
+    poetry-core
+    setuptools
+  ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
 
   makeWrapperArgs = [
     "--prefix"
@@ -40,7 +52,7 @@ buildPythonPackage rec {
   ];
 
   _flet_version = ''
-    version = "${version}"
+    flet_version = "${version}"
     def update_version():
       pass
   '';
@@ -69,6 +81,14 @@ buildPythonPackage rec {
     cookiecutter
     fastapi
     uvicorn
+    msgpack
+    numpy
+    pillow
+    scikit-image
+  ];
+
+  pytestFlags = [
+    "tests/"
   ];
 
   pythonImportsCheck = [ "flet" ];
