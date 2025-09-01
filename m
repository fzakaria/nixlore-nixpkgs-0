From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.modules.evalModules: Use v2 merge of freeformType and fix+deprecate bad types
Date: Mon, 01 Sep 2025 13:35:24 +0000
Message-ID: <439189.patch.c58629cb7ee6@nixpkgs.nixlore.dev>
In-Reply-To: <439189@nixpkgs.nixlore.dev>
References: <439189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439189/commits/c58629cb7ee6e4e18805499c43065c743d0e7bd1
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow bad types (not in attrsOf) to be used in freeformType again, but
add a deprecation message.

lib.either is special-cased, because it provides a less useful message
for its own problem, which is best to ignore when that occurs in
a freeformType.
---
 lib/modules.nix | 25 ++++++++++++++++++-------
 lib/types.nix   |  2 ++
 2 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 3330579952de..800eb34b1fa6 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -276,13 +276,24 @@ let
 
           # If freeformType is set, this is for definitions that don't have an associated option
           freeformConfig =
-            let
-              defs = map (def: {
-                file = def.file;
-                value = setAttrByPath def.prefix def.value;
-              }) merged.unmatchedDefns;
-            in
-            if defs == [ ] then { } else declaredConfig._module.freeformType.merge prefix defs;
+            if merged.unmatchedDefns == [ ] then
+              { }
+            else
+              let
+                defs = map (def: {
+                  file = def.file;
+                  value = setAttrByPath def.prefix def.value;
+                }) merged.unmatchedDefns;
+                mergedFreeform = mergeDefinitions prefix declaredConfig._module.freeformType defs;
+              in
+              # TODO (after 25.11): make this throw or just use mergedFreeform.checkedAndMerged.value, which throws
+              warnIf (mergedFreeform.checkedAndMerged.headError != null)
+                "freeformType at `${showOption prefix}` does not pass type check. If you are the maintainer, please provide the correct type. It probably just needs to be wrapped in attrsOf."
+                (
+                  # Use valueMeta to silence a warning from `either`, which is a more general but worse duplicate
+                  mergedFreeform.checkedAndMerged.valueMeta._deprecatedFreeformTypeValueOverride
+                    or mergedFreeform.checkedAndMerged.value
+                );
 
         in
         if declaredConfig._module.freeformType == null then
diff --git a/lib/types.nix b/lib/types.nix
index 159e0e26b26f..d455b9902fa7 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1449,6 +1449,8 @@ let
                     rec {
                       valueMeta = {
                         inherit headError;
+                        # Allow freeformType to suppress the warning below, because it has a more specific solution.
+                        _deprecatedFreeformTypeValueOverride = mergeOneOption loc defs;
                       };
                       headError = {
                         message = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
