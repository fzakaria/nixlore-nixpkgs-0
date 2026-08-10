From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: replace `map (x: x.attr)` with `catAttrs`
Date: Mon, 10 Aug 2026 13:52:27 +0000
Message-ID: <551152.patch.741494f04db5@nixpkgs.nixlore.dev>
In-Reply-To: <551152@nixpkgs.nixlore.dev>
References: <551152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551152/commits/741494f04db5124a8af24fd1bdca17eb7149e59e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/asserts.nix         | 5 ++++-
 lib/customisation.nix   | 3 ++-
 lib/deprecated/misc.nix | 2 +-
 lib/gvariant.nix        | 3 ++-
 lib/meta-types.nix      | 9 +++++----
 lib/modules.nix         | 6 +++---
 lib/options.nix         | 5 +++--
 lib/types.nix           | 2 +-
 8 files changed, 21 insertions(+), 14 deletions(-)

diff --git a/lib/asserts.nix b/lib/asserts.nix
index f35924004bbd..ceca620cf0d9 100644
--- a/lib/asserts.nix
+++ b/lib/asserts.nix
@@ -7,6 +7,9 @@ let
   inherit (lib.lists)
     filter
     ;
+  inherit (lib.attrsets)
+    catAttrs
+    ;
   inherit (lib.trivial)
     showWarnings
     ;
@@ -192,7 +195,7 @@ rec {
   checkAssertWarn =
     assertions: warnings: val:
     let
-      failedAssertions = map (x: x.message) (filter (x: !x.assertion) assertions);
+      failedAssertions = catAttrs "message" (filter (x: !x.assertion) assertions);
     in
     if failedAssertions != [ ] then
       throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
diff --git a/lib/customisation.nix b/lib/customisation.nix
index 883f99928a49..c732a3dcc7d8 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -2,6 +2,7 @@
 
 let
   inherit (builtins)
+    catAttrs
     intersectAttrs
     unsafeGetAttrPos
     ;
@@ -406,7 +407,7 @@ rec {
           ++ [
             {
               name = "all";
-              value = map (x: x.value) outputsList;
+              value = catAttrs "value" outputsList;
             }
           ]
         )
diff --git a/lib/deprecated/misc.nix b/lib/deprecated/misc.nix
index 092b3abfd6a0..0c9e9fe57ae4 100644
--- a/lib/deprecated/misc.nix
+++ b/lib/deprecated/misc.nix
@@ -241,7 +241,7 @@ let
   # See https://github.com/NixOS/nixpkgs/pull/194391 for details.
   closePropagationFast =
     list:
-    map (x: x.val) (
+    builtins.catAttrs "val" (
       builtins.genericClosure {
         startSet = map (x: {
           key = x.outPath;
diff --git a/lib/gvariant.nix b/lib/gvariant.nix
index d47d5120ef9a..11645e7701f8 100644
--- a/lib/gvariant.nix
+++ b/lib/gvariant.nix
@@ -14,6 +14,7 @@
 
 let
   inherit (lib)
+    catAttrs
     concatMapStringsSep
     concatStrings
     escape
@@ -409,7 +410,7 @@ rec {
     elems:
     let
       gvarElems = map mkValue elems;
-      tupleType = type.tupleOf (map (e: e.type) gvarElems);
+      tupleType = type.tupleOf (catAttrs "type" gvarElems);
     in
     mkPrimitive tupleType gvarElems
     // {
diff --git a/lib/meta-types.nix b/lib/meta-types.nix
index 264c921eb54e..a907d1676061 100644
--- a/lib/meta-types.nix
+++ b/lib/meta-types.nix
@@ -16,6 +16,7 @@ let
     any
     attrNames
     attrValues
+    catAttrs
     concatMap
     isFunction
     isBool
@@ -141,10 +142,10 @@ lib.fix (self: {
     assert all isTypeDef types;
     let
       # Store a list of functions so we don't have to pay the cost of attrset lookups at runtime.
-      funcs = map (t: t.verify) types;
+      funcs = catAttrs "verify" types;
     in
     {
-      name = "union<${concatStringsSep "," (map (t: t.name) types)}>";
+      name = "union<${concatStringsSep "," (catAttrs "name" types)}>";
       verify = v: any (func: func v) funcs;
     };
 
@@ -153,10 +154,10 @@ lib.fix (self: {
     assert all isTypeDef types;
     let
       # Store a list of functions so we don't have to pay the cost of attrset lookups at runtime.
-      funcs = map (t: t.verify) types;
+      funcs = catAttrs "verify" types;
     in
     {
-      name = "intersection<${concatStringsSep "," (map (t: t.name) types)}>";
+      name = "intersection<${concatStringsSep "," (catAttrs "name" types)}>";
       verify = v: all (func: func v) funcs;
     };
 
diff --git a/lib/modules.nix b/lib/modules.nix
index a206ed6ed8e2..2e5228d232cb 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -566,7 +566,7 @@ let
         let
           keyFilter = filter (attrs: !isDisabled modulesPath disabled attrs);
         in
-        map (attrs: attrs.module) (genericClosure {
+        catAttrs "module" (genericClosure {
           startSet = keyFilter modules;
           operator = attrs: keyFilter attrs.modules;
         });
@@ -1148,8 +1148,8 @@ let
     // {
       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
       inherit (res.defsFinal') highestPrio;
-      definitions = map (def: def.value) res.defsFinal;
-      files = map (def: def.file) res.defsFinal;
+      definitions = catAttrs "value" res.defsFinal;
+      files = catAttrs "file" res.defsFinal;
       definitionsWithLocations = res.defsFinal;
       inherit (res) isDefined;
       inherit (res.checkedAndMerged) valueMeta;
diff --git a/lib/options.nix b/lib/options.nix
index 6e5383fab455..158cbac09613 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -29,6 +29,7 @@ let
     ;
   inherit (lib.attrsets)
     attrByPath
+    catAttrs
     optionalAttrs
     showAttrPath
     ;
@@ -539,7 +540,7 @@ rec {
 
     :::
   */
-  getValues = map (x: x.value);
+  getValues = catAttrs "value";
 
   /**
     Extracts values of all `file` keys of the given list
@@ -561,7 +562,7 @@ rec {
 
     :::
   */
-  getFiles = map (x: x.file);
+  getFiles = catAttrs "file";
 
   # Generate documentation template from the list of option declaration like
   # the set generated with filterOptionSets.
diff --git a/lib/types.nix b/lib/types.nix
index 3002b3c2bf8e..32a56dc98e38 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -608,7 +608,7 @@ rec {
     description = "fileset";
     descriptionClass = "noun";
     check = isFileset;
-    merge = loc: defs: unions (map (x: x.value) defs);
+    merge = loc: defs: unions (getValues defs);
     emptyValue.value = empty;
   };
 
