From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-key-value-aio: drop pytest-xdist
Date: Tue, 27 Jan 2026 03:31:24 +0000
Message-ID: <484275.patch.ab99ecdf5395@nixpkgs.nixlore.dev>
In-Reply-To: <484275@nixpkgs.nixlore.dev>
References: <484275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484275/commits/ab99ecdf5395e0117d94c0fa07c7df166f0c5344
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/strawgate/py-key-value/issues/266
---
 .../py-key-value-aio/default.nix               | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-key-value-aio/default.nix b/pkgs/development/python-modules/py-key-value-aio/default.nix
index fbfc67f3e665..ca7f2530637e 100644
--- a/pkgs/development/python-modules/py-key-value-aio/default.nix
+++ b/pkgs/development/python-modules/py-key-value-aio/default.nix
@@ -58,7 +58,6 @@
   inline-snapshot,
   py-key-value-shared-test,
   pytest-asyncio,
-  pytest-xdist,
   pytestCheckHook,
 }:
 
@@ -81,6 +80,18 @@ buildPythonPackage (finalAttrs: {
       --replace-fail \
         "uv_build>=0.8.2,<0.9.0" \
         "uv_build"
+  ''
+  # Tests fail when using pytest-xdist ('Worker crashes')
+  # https://github.com/strawgate/py-key-value/issues/266
+  + ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        '"-n=auto",' \
+        ""
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        '"--dist=loadfile",' \
+        ""
   '';
 
   build-system = [
@@ -160,7 +171,6 @@ buildPythonPackage (finalAttrs: {
     inline-snapshot
     py-key-value-shared-test
     pytest-asyncio
-    pytest-xdist
     pytestCheckHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.disk
@@ -183,6 +193,10 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # keyring.errors.PasswordSetError: Can't store password on keychain: (-61, 'Unknown Error')
     "tests/stores/keyring/test_keyring.py"
+
+    # Worker crashes
+    # https://github.com/strawgate/py-key-value/issues/266
+    "tests/stores/rocksdb/test_rocksdb.py"
   ];
 
   meta = {
