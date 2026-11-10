From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] lib/modules/mergeDefinitions: inline checking of v2 coherence
Date: Tue, 10 Nov 2026 17:56:39 +0000
Message-ID: <586292.patch.c95ef7173267@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/c95ef7173267871bece8138f2acb617b2385ac68
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only call the function on error, and save the function call.
---
 lib/modules.nix | 63 +++++++++++++++++++++++--------------------------
 1 file changed, 29 insertions(+), 34 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 49559731b8bf..61c70b391604 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1346,31 +1346,26 @@ let
     in
     throw "The option `${showOption loc}' is read-only, but it's set multiple times. Definition values:${showDefs separateDefs}";
 
-  # Check that a type with v2 merge has a coherent check attribute.
-  # Throws an error if the type uses an ad-hoc `type // { check }` override.
-  # Returns the last argument like `seq`, allowing usage: checkV2MergeCoherence loc type expr
-  checkV2MergeCoherence =
-    loc: type: result:
-    if type.check.isV2MergeCoherent or false then
-      result
-    else
-      throw ''
-        The option `${showOption loc}' has a type `${type.description}' that uses
-        an ad-hoc `type // { check = ...; }' override, which is incompatible with
-        the v2 merge mechanism.
+  # Throws an error for a type using an ad-hoc `type // { check }` override.
+  throwNoV2MergeCoherence =
+    loc: type:
+    throw ''
+      The option `${showOption loc}' has a type `${type.description}' that uses
+      an ad-hoc `type // { check = ...; }' override, which is incompatible with
+      the v2 merge mechanism.
 
-        Please use `lib.types.addCheck` instead of `type // { check }' to add
-        custom validation. For example:
+      Please use `lib.types.addCheck` instead of `type // { check }' to add
+      custom validation. For example:
 
-          lib.types.addCheck baseType (value: /* your check */)
+        lib.types.addCheck baseType (value: /* your check */)
 
-        instead of:
+      instead of:
 
-          baseType // { check = value: /* your check */; }
+        baseType // { check = value: /* your check */; }
 
-        Alternatively, this message may also occur as false positive when mixing Nixpkgs
-        versions, if one Nixpkgs is between 83fed2e6..58696117 (Aug 28 - Oct 28 2025)
-      '';
+      Alternatively, this message may also occur as false positive when mixing Nixpkgs
+      versions, if one Nixpkgs is between 83fed2e6..58696117 (Aug 28 - Oct 28 2025)
+    '';
 
   # Merge definitions of a value of a given type.
   mergeDefinitions = loc: type: defs: rec {
@@ -1469,23 +1464,23 @@ let
       )
         (
           if type.merge ? v2 then
-            let
-              # Check for v2 merge coherence
-              r = checkV2MergeCoherence loc type (
-                type.merge.v2 {
+            if type.check.isV2MergeCoherent or false then
+              let
+                r = type.merge.v2 {
                   inherit loc;
                   defs = defsFinal;
-                }
-              );
-            in
-            r
-            // {
-              valueMeta = r.valueMeta // {
-                _internal = {
-                  inherit type;
                 };
-              };
-            }
+              in
+              r
+              // {
+                valueMeta = r.valueMeta // {
+                  _internal = {
+                    inherit type;
+                  };
+                };
+              }
+            else
+              throwNoV2MergeCoherence loc type
           else
             {
               headError = null;
