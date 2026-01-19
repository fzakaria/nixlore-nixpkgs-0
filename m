From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.autobahn: 24.4.2 -> 25.12.2
Date: Mon, 19 Jan 2026 08:58:47 +0000
Message-ID: <481579.patch.e29565865523@nixpkgs.nixlore.dev>
In-Reply-To: <481579@nixpkgs.nixlore.dev>
References: <481579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481579/commits/e295658655232359902fcd311f27554e33bf7300
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/crossbario/autobahn-python/compare/v24.4.2...v25.12.2

Changelog: https://github.com/crossbario/autobahn-python/blob/refs/tags/v25.12.2/docs/changelog.rst
---
 .../python-modules/autobahn/default.nix       | 126 ++++++++++--------
 1 file changed, 72 insertions(+), 54 deletions(-)

diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
index e10fba4c46f1..c0c31b346e2e 100644
--- a/pkgs/development/python-modules/autobahn/default.nix
+++ b/pkgs/development/python-modules/autobahn/default.nix
@@ -2,56 +2,66 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
-  attrs,
-  argon2-cffi,
-  cbor2,
+
+  # build-system
   cffi,
+  hatchling,
+  setuptools,
+
+  # dependencies
   cryptography,
-  flatbuffers,
   hyperlink,
-  mock,
-  msgpack,
-  passlib,
-  py-ubjson,
   pynacl,
-  pygobject3,
+  txaio,
+
+  # optional-dependencies
+  # compress
+  python-snappy,
+  # encryption
+  base58,
   pyopenssl,
   qrcode,
-  pytest-asyncio_0,
-  python-snappy,
-  pytestCheckHook,
-  pythonOlder,
   service-identity,
-  setuptools,
-  twisted,
-  txaio,
+  # scram
+  argon2-cffi,
+  passlib,
+  # serialization
+  cbor2,
+  flatbuffers,
+  msgpack,
   ujson,
+  py-ubjson,
+  # twisted
+  attrs,
+  twisted,
   zope-interface,
+  # ui
+  pygobject3,
+
+  # tests
+  mock,
+  pytest-asyncio_0,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "autobahn";
-  version = "24.4.2";
+  version = "25.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "crossbario";
     repo = "autobahn-python";
-    tag = "v${version}";
-    hash = "sha256-aeTE4a37zr83KZ+v947XikzFrHAhkZ4mj4tXdkQnB84=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vSS7DpfGfNwQT8OsgEXJaP5J40QFIopdAD94/y7/jFY=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # removal of broken pytest-asyncio markers
-      url = "https://github.com/crossbario/autobahn-python/commit/7bc85b34e200640ab98a41cfddb38267f39bc92e.patch";
-      hash = "sha256-JbuYWQhvjlXuHde8Z3ZSJAyrMOdIcE1GOq+Eh2HTz8c=";
-    })
+  build-system = [
+    cffi
+    hatchling
+    setuptools
   ];
 
-  build-system = [ setuptools ];
-
   dependencies = [
     cryptography
     hyperlink
@@ -59,29 +69,6 @@ buildPythonPackage rec {
     txaio
   ];
 
-  nativeCheckInputs = [
-    mock
-    pytest-asyncio_0
-    pytestCheckHook
-  ]
-  ++ optional-dependencies.scram
-  ++ optional-dependencies.serialization;
-
-  preCheck = ''
-    # Run asyncio tests (requires twisted)
-    export USE_ASYNCIO=1
-  '';
-
-  enabledTestPaths = [
-    "./autobahn"
-  ];
-
-  disabledTestPaths = [
-    "./autobahn/twisted"
-  ];
-
-  pythonImportsCheck = [ "autobahn" ];
-
   optional-dependencies = lib.fix (self: {
     all =
       self.accelerate
@@ -97,6 +84,8 @@ buildPythonPackage rec {
     ];
     compress = [ python-snappy ];
     encryption = [
+      base58
+      # ecdsa (marked as insecure)
       pynacl
       pyopenssl
       qrcode # pytrie
@@ -123,11 +112,40 @@ buildPythonPackage rec {
     ui = [ pygobject3 ];
   });
 
+  pythonImportsCheck = [ "autobahn" ];
+
+  nativeCheckInputs = [
+    mock
+    pytest-asyncio_0
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.encryption
+  ++ finalAttrs.passthru.optional-dependencies.scram
+  ++ finalAttrs.passthru.optional-dependencies.serialization;
+
+  preCheck = ''
+    # Run asyncio tests (requires twisted)
+    export USE_ASYNCIO=1
+    rm src/autobahn/__init__.py
+  '';
+
+  enabledTestPaths = [
+    "src/autobahn"
+  ];
+
+  disabledTestPaths = [
+    "src/autobahn/twisted"
+
+    # Requires insecure ecdsa library
+    "src/autobahn/wamp/test/test_wamp_cryptosign.py"
+  ];
+
   meta = {
-    changelog = "https://github.com/crossbario/autobahn-python/blob/${src.rev}/docs/changelog.rst";
     description = "WebSocket and WAMP in Python for Twisted and asyncio";
     homepage = "https://crossbar.io/autobahn";
+    downloadPage = "https://github.com/crossbario/autobahn-python";
+    changelog = "https://github.com/crossbario/autobahn-python/blob/${finalAttrs.src.tag}/docs/changelog.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
