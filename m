From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/tests: make sure types.pathWith does not instantiate
Date: Fri, 10 Jul 2026 15:22:56 +0000
Message-ID: <540399.patch.94072f9db51b@nixpkgs.nixlore.dev>
In-Reply-To: <540399@nixpkgs.nixlore.dev>
References: <540399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540399/commits/94072f9db51bd82c2178a60569c39f3d5a9eddf3
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See previous commit.
---
 lib/tests/modules.sh           |  3 +++
 lib/tests/modules/pathWith.nix | 25 ++++++++++++++++++++++++-
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 94aeea299e04..71140e26ce53 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -742,6 +742,9 @@ checkConfigOutput '^38|27$' options.submoduleLine38.declarationPositions.1.line
 # nested options work
 checkConfigOutput '^34$' options.nested.nestedLine34.declarationPositions.0.line ./declaration-positions.nix
 
+# types.pathWith in-module assertions
+checkConfigOutput '"ok"' config.assertionsResult ./pathWith.nix
+
 # types.pathWith { inStore = true; }
 checkConfigOutput '".*/store/0lz9p8xhf89kb1c1kk6jxrzskaiygnlh-bash-5.2-p15.drv"' config.pathInStore.ok1 ./pathWith.nix
 checkConfigOutput '".*/store/0fb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15"' config.pathInStore.ok2 ./pathWith.nix
diff --git a/lib/tests/modules/pathWith.nix b/lib/tests/modules/pathWith.nix
index 98ba39cb2c4b..62b0a7542b16 100644
--- a/lib/tests/modules/pathWith.nix
+++ b/lib/tests/modules/pathWith.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ config, lib, ... }:
 let
   inherit (builtins)
     storeDir
@@ -12,6 +12,8 @@ in
   imports = [
     {
       options = {
+        assertionsResult = mkOption { };
+
         pathInStore = mkOption { type = types.lazyAttrsOf (types.pathWith { inStore = true; }); };
         pathNotInStore = mkOption { type = types.lazyAttrsOf (types.pathWith { inStore = false; }); };
         anyPath = mkOption { type = types.lazyAttrsOf (types.pathWith { }); };
@@ -23,6 +25,13 @@ in
             }
           );
         };
+        absolutePath = mkOption {
+          type = types.lazyAttrsOf (
+            types.pathWith {
+              absolute = true;
+            }
+          );
+        };
 
         # This conflicts with `conflictingPathOptionType` below.
         conflictingPathOptionType = mkOption { type = types.pathWith { absolute = true; }; };
@@ -85,7 +94,21 @@ in
   absolutePathNotInStore.bad1 = "./this/is/relative";
   absolutePathNotInStore.bad2 = "${storeDir}/0fb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15";
 
+  absolutePath.ok1 = "/var/lib/postgresql";
+  absolutePath.ok2 = {
+    type = "derivation";
+    outPath = abort "do not instantiate (via outPath)";
+    drvPath = abort "do not instantiate (via drvPath)";
+    meta.description = "just a test fixture";
+  };
+
   conflictingPathOptionType = "/foo/bar";
 
   impossiblePathOptionType = "/foo/bar";
+
+  assertionsResult =
+    assert config.absolutePath.ok1 == "/var/lib/postgresql";
+    assert config.absolutePath.ok2.type == "derivation";
+    assert config.absolutePath.ok2.meta.description == "just a test fixture";
+    "ok";
 }
