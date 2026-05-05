From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-test-driver: make testScript mergeable
Date: Tue, 05 May 2026 14:29:11 +0000
Message-ID: <516885.patch.6009358f4ce6@nixpkgs.nixlore.dev>
In-Reply-To: <516885@nixpkgs.nixlore.dev>
References: <516885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516885/commits/6009358f4ce6eb38e8c237984f5885dfbe7ff16c
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/testScript.nix | 49 +++++++++++++++-----------------
 1 file changed, 23 insertions(+), 26 deletions(-)

diff --git a/nixos/lib/testing/testScript.nix b/nixos/lib/testing/testScript.nix
index e9da13d20c75..eaf98ef4314b 100644
--- a/nixos/lib/testing/testScript.nix
+++ b/nixos/lib/testing/testScript.nix
@@ -8,19 +8,32 @@ testModuleArgs@{
 }:
 let
   inherit (lib) mkOption types;
-  inherit (types) either str functionTo;
+  inherit (types)
+    lines
+    str
+    functionTo
+    coercedTo
+    ;
+  testScriptArgs = {
+    nodes = lib.mapAttrs (
+      k: v:
+      if v.virtualisation.useNixStoreImage then
+        # prevent infinite recursion when testScript would
+        # reference v's toplevel
+        config.withoutTestScriptReferences.nodesCompat.${k}
+      else
+        # reuse memoized config
+        v
+    ) config.nodesCompat;
+    containers = config.containers;
+  };
 in
 {
   options = {
     testScript = mkOption {
-      type = either str (functionTo str);
-      apply =
-        v:
-        if lib.isFunction v then
-          # Only pass args the testScript function expects.
-          args: v (builtins.intersectAttrs (lib.functionArgs v) args)
-        else
-          v;
+      type = coercedTo (functionTo lines) (
+        v: v (builtins.intersectAttrs (lib.functionArgs v) testScriptArgs)
+      ) lines;
       description = ''
         A series of python declarations and statements that you write to perform
         the test.
@@ -50,23 +63,7 @@ in
     withoutTestScriptReferences.includeTestScriptReferences = false;
     withoutTestScriptReferences.testScript = lib.mkForce "testscript omitted";
 
-    testScriptString =
-      if lib.isFunction config.testScript then
-        config.testScript {
-          nodes = lib.mapAttrs (
-            k: v:
-            if v.virtualisation.useNixStoreImage then
-              # prevent infinite recursion when testScript would
-              # reference v's toplevel
-              config.withoutTestScriptReferences.nodesCompat.${k}
-            else
-              # reuse memoized config
-              v
-          ) config.nodesCompat;
-          containers = config.containers;
-        }
-      else
-        config.testScript;
+    testScriptString = config.testScript;
 
     nodeDefaults =
       { config, name, ... }:
