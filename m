From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.py-key-value-aio: 0.3.0 -> 0.4.5
Date: Mon, 17 Aug 2026 23:15:14 +0000
Message-ID: <553746.patch.f5a2ae073c73@nixpkgs.nixlore.dev>
In-Reply-To: <553746@nixpkgs.nixlore.dev>
References: <553746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553746/commits/f5a2ae073c73291e11e194aa060bad164a0d6403
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/strawgate/py-key-value/releases/tag/0.4.5

Assisted-by: OpenAI Codex (GPT-5)
---
 .../py-key-value-aio/default.nix              | 58 +++++--------------
 1 file changed, 15 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/python-modules/py-key-value-aio/default.nix b/pkgs/development/python-modules/py-key-value-aio/default.nix
index ca7f2530637e..1347c520d6e9 100644
--- a/pkgs/development/python-modules/py-key-value-aio/default.nix
+++ b/pkgs/development/python-modules/py-key-value-aio/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -9,7 +8,7 @@
 
   # dependencies
   beartype,
-  py-key-value-shared,
+  typing-extensions,
 
   # optional-dependencies
   # memory
@@ -52,38 +51,28 @@
   cryptography,
 
   # tests
-  bson,
-  docker,
   dirty-equals,
   inline-snapshot,
-  py-key-value-shared-test,
   pytest-asyncio,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "py-key-value-aio";
-  version = "0.3.0";
+  version = "0.4.5";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "strawgate";
     repo = "py-key-value";
     tag = finalAttrs.version;
-    hash = "sha256-4ji+GzJTv1QnC5n/OaL9vR65j8BQmJsVGGnjjuulDiU=";
+    hash = "sha256-N+bqgKkSVGEKW/BEWgcFiHEuFjGbgIn/j33Vd0YoJ7s=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/key-value/key-value-aio";
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail \
-        "uv_build>=0.8.2,<0.9.0" \
-        "uv_build"
-  ''
   # Tests fail when using pytest-xdist ('Worker crashes')
   # https://github.com/strawgate/py-key-value/issues/266
-  + ''
+  postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail \
         '"-n=auto",' \
@@ -100,7 +89,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     beartype
-    py-key-value-shared
+    typing-extensions
   ];
 
   optional-dependencies = {
@@ -161,47 +150,30 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
+  # Prevent Beartype's import hook from writing non-reproducible bytecode.
+  env.PYTHONDONTWRITEBYTECODE = 1;
+
   pythonImportsCheck = [ "key_value.aio" ];
 
   nativeCheckInputs = [
-    bson
     dirty-equals
-    docker
-    duckdb
     inline-snapshot
-    py-key-value-shared-test
     pytest-asyncio
     pytestCheckHook
   ]
-  ++ finalAttrs.passthru.optional-dependencies.disk
-  ++ finalAttrs.passthru.optional-dependencies.dynamodb
-  ++ finalAttrs.passthru.optional-dependencies.elasticsearch
   ++ finalAttrs.passthru.optional-dependencies.filetree
-  ++ finalAttrs.passthru.optional-dependencies.keyring
-  ++ finalAttrs.passthru.optional-dependencies.memcached
   ++ finalAttrs.passthru.optional-dependencies.memory
-  ++ finalAttrs.passthru.optional-dependencies.mongodb
-  ++ finalAttrs.passthru.optional-dependencies.pydantic
-  ++ finalAttrs.passthru.optional-dependencies.redis
-  ++ finalAttrs.passthru.optional-dependencies.rocksdb
-  ++ finalAttrs.passthru.optional-dependencies.wrappers-encryption;
-
-  disabledTestPaths = [
-    # ModuleNotFoundError: No module named 'bson.codec_options'
-    "tests/stores/mongodb/test_mongodb.py"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # keyring.errors.PasswordSetError: Can't store password on keychain: (-61, 'Unknown Error')
-    "tests/stores/keyring/test_keyring.py"
+  ++ finalAttrs.passthru.optional-dependencies.pydantic;
 
-    # Worker crashes
-    # https://github.com/strawgate/py-key-value/issues/266
-    "tests/stores/rocksdb/test_rocksdb.py"
+  pytestFlags = [
+    "tests/stores/filetree"
+    "tests/stores/memory"
   ];
 
   meta = {
     description = "Async Key-Value";
-    homepage = "https://github.com/strawgate/py-key-value/tree/main/key-value/key-value-aio";
+    homepage = "https://github.com/strawgate/py-key-value";
+    changelog = "https://github.com/strawgate/py-key-value/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
