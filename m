From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.flet: various fixes to the build
Date: Mon, 15 Sep 2025 03:53:31 +0000
Message-ID: <443053.patch.7ba632469338@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/7ba63246933892e54a2f1511863a53f1732405a0
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flet/default.nix           | 42 ++++++++++++-------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index c7e2775fe153..b89bb04671d6 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -4,12 +4,12 @@
   flet-client-flutter,
 
   # build-system
-  poetry-core,
-  pytestCheckHook,
+  setuptools,
 
-  # propagates
+  # dependencies
   fastapi,
   httpx,
+  msgpack,
   oauthlib,
   packaging,
   qrcode,
@@ -19,6 +19,13 @@
   watchdog,
   websocket-client,
   websockets,
+
+  # tests
+  numpy,
+  pillow,
+  pytest-asyncio,
+  pytestCheckHook,
+  scikit-image,
 }:
 
 buildPythonPackage rec {
@@ -28,9 +35,7 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/sdk/python/packages/flet";
 
-  build-system = [ poetry-core ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  build-system = [ setuptools ];
 
   makeWrapperArgs = [
     "--prefix"
@@ -40,7 +45,7 @@ buildPythonPackage rec {
   ];
 
   _flet_version = ''
-    version = "${version}"
+    flet_version = "${version}"
     def update_version():
       pass
   '';
@@ -56,19 +61,26 @@ buildPythonPackage rec {
   '';
 
   dependencies = [
+    cookiecutter
     fastapi
-    uvicorn
-    websocket-client
-    watchdog
-    oauthlib
-    websockets
     httpx
+    msgpack
+    oauthlib
     packaging
-    repath
     qrcode
-    cookiecutter
-    fastapi
+    repath
     uvicorn
+    watchdog
+    websocket-client
+    websockets
+  ];
+
+  nativeCheckInputs = [
+    numpy
+    pillow
+    pytest-asyncio
+    pytestCheckHook
+    scikit-image
   ];
 
   pythonImportsCheck = [ "flet" ];
