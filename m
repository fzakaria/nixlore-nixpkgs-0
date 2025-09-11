From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] lib.types: add ronNamedStructOf type
Date: Thu, 11 Sep 2025 21:52:58 +0000
Message-ID: <442207.patch.1fa83a479172@nixpkgs.nixlore.dev>
In-Reply-To: <442207@nixpkgs.nixlore.dev>
References: <442207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442207/commits/1fa83a4791720ff82e9e4454fd98466cfcfaf833
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  7 ++
 lib/tests/modules/ronNamedStructOf.nix        | 81 ++++++++++++++++++
 lib/types.nix                                 | 83 +++++++++++++++++++
 .../development/option-types.section.md       |  8 ++
 4 files changed, 179 insertions(+)
 create mode 100644 lib/tests/modules/ronNamedStructOf.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 1771ef36fbdf..8f876d8e024f 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -844,6 +844,13 @@ checkConfigError 'A definition for option .* is not of type .RON enum, one of "R
 checkConfigError 'A definition for option .* is not of type .RON enum, one of "Point", "Line".*' config.invalidWithValues ./ronEnum.nix
 checkConfigError 'A definition for option .* is not of type .RON enum, one of "Red", "Green", "Blue".*' config.invalidNotRonEnum ./ronEnum.nix
 
+# types.ronNamedStructOf
+checkConfigOutput '{"_type":"ron-named-struct","name":"Point","value":{"x":10,"y":20}}' config.validPoint ./ronNamedStructOf.nix
+checkConfigOutput '{"_type":"ron-named-struct","name":"Person","value":{"age":"30","name":"Alice"}}' config.validPerson ./ronNamedStructOf.nix
+checkConfigError 'A definition for option .* is not of type .RON named struct of signed integer.*' config.invalidNotRonNamedStruct ./ronNamedStructOf.nix
+checkConfigError 'A definition for option .* is not of type .signed integer.*' config.invalidWrongType ./ronNamedStructOf.nix
+checkConfigError 'The option .* has conflicting struct names' config.invalidMixedNames ./ronNamedStructOf.nix
+
 # types.ronOptionalOf
 checkConfigOutput '{"_type":"ron-optional","value":null}' config.validNone ./ronOptionalOf.nix
 checkConfigOutput '{"_type":"ron-optional","value":42}' config.validSome ./ronOptionalOf.nix
diff --git a/lib/tests/modules/ronNamedStructOf.nix b/lib/tests/modules/ronNamedStructOf.nix
new file mode 100644
index 000000000000..347c41393c3b
--- /dev/null
+++ b/lib/tests/modules/ronNamedStructOf.nix
@@ -0,0 +1,81 @@
+{ lib, ... }:
+let
+  # Mock mkNamedStruct since lib.ron doesn't exist in this branch yet
+  mkNamedStruct =
+    { name, value }:
+    {
+      _type = "ron-named-struct";
+      inherit name value;
+    };
+in
+{
+  options = {
+    validPoint = lib.mkOption {
+      type = lib.types.ronNamedStructOf lib.types.int;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+
+    validPerson = lib.mkOption {
+      type = lib.types.ronNamedStructOf lib.types.str;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+
+    invalidNotRonNamedStruct = lib.mkOption {
+      type = lib.types.ronNamedStructOf lib.types.int;
+    };
+
+    invalidWrongType = lib.mkOption {
+      type = lib.types.ronNamedStructOf lib.types.int;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+
+    invalidMixedNames = lib.mkOption {
+      type = lib.types.ronNamedStructOf lib.types.int;
+    };
+  };
+
+  config = {
+    validPoint = mkNamedStruct {
+      name = "Point";
+      value = {
+        x = 10;
+        y = 20;
+      };
+    };
+    validPerson = mkNamedStruct {
+      name = "Person";
+      value = {
+        name = "Alice";
+        age = "30";
+      };
+    };
+    invalidNotRonNamedStruct = {
+      x = 10;
+      y = 20;
+    };
+    invalidWrongType = mkNamedStruct {
+      name = "Point";
+      value = {
+        x = "not an int";
+        y = 20;
+      };
+    };
+    invalidMixedNames = lib.mkMerge [
+      (mkNamedStruct {
+        name = "Point";
+        value = {
+          x = 10;
+        };
+      })
+      (mkNamedStruct {
+        name = "Line";
+        value = {
+          x = 20;
+        };
+      })
+    ];
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index f4aa380828c3..21d4dea76a1e 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1061,6 +1061,89 @@ let
           };
         };
 
+      ronNamedStructOf =
+        elemType:
+        let
+          # Push down position info from the value attribute set
+          pushPositions = map (
+            def:
+            mapAttrs (n: v: {
+              inherit (def) file;
+              value = v;
+            }) def.value.value
+          );
+        in
+        mkOptionType rec {
+          name = "ronNamedStructOf";
+          description = "RON named struct of ${
+            optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType
+          }";
+          descriptionClass = "composite";
+          check = x: isType "ron-named-struct" x && isString x.name && isAttrs x.value;
+          merge = {
+            __functor =
+              self: loc: defs:
+              (self.v2 { inherit loc defs; }).value;
+            v2 =
+              { loc, defs }:
+              let
+                headError = checkDefsForError check loc defs;
+              in
+              if headError != null then
+                {
+                  inherit headError;
+                  value = null;
+                  valueMeta = { };
+                }
+              else
+                let
+                  # Check that all names are equal
+                  firstName = (builtins.head defs).value.name;
+                  allNamesEqual = builtins.all (def: def.value.name == firstName) defs;
+                in
+                if !allNamesEqual then
+                  {
+                    headError = {
+                      message = "The option `${showOption loc}` has conflicting struct names in ${showFiles (getFiles defs)}.";
+                    };
+                    value = null;
+                    valueMeta = { };
+                  }
+                else
+                  let
+                    # Merge the inner attribute sets
+                    evals = filterAttrs (n: v: v.optionalValue ? value) (
+                      zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)
+                    );
+                    mergedAttrs = mapAttrs (n: v: v.optionalValue.value) evals;
+                  in
+                  {
+                    headError = null;
+                    value = {
+                      _type = "ron-named-struct";
+                      name = firstName;
+                      value = mergedAttrs;
+                    };
+                    valueMeta.attrs = mapAttrs (n: v: v.checkedAndMerged.valueMeta) evals;
+                  };
+          };
+          getSubOptions =
+            prefix:
+            elemType.getSubOptions (
+              prefix
+              ++ [
+                "value"
+                "<name>"
+              ]
+            );
+          inherit (elemType) getSubModules;
+          substSubModules = m: ronNamedStructOf (elemType.substSubModules m);
+          functor = elemTypeFunctor name { inherit elemType; } // {
+            type = payload: types.ronNamedStructOf payload.elemType;
+          };
+          nestedTypes.elemType = elemType;
+        };
+
       ronOptionalOf =
         elemType:
         mkOptionType rec {
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 1a2b9892ba2e..a2fe257be28a 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -261,6 +261,14 @@ merging is handled.
     to create values of this type. Similar to `types.enum` but for RON enum values.
     Multiple definitions cannot be merged.
 
+`types.ronNamedStructOf` *`elemType`*
+
+:   A RON named struct where all fields are of *`elemType`* type. This type accepts attribute sets with
+    `_type = "ron-named-struct"`, a `name` field containing the struct type name, and a `value`
+    field containing an attribute set. Multiple definitions with the same name are merged by joining
+    their field attribute sets. Use `lib.ron.mkNamedStruct` to create values of this type, e.g.
+    `types.ronNamedStructOf int`.
+
 `types.ronOptionalOf` *`elemType`*
 
 :   RON optional of *`elemType`* type. This type accepts attribute sets with `_type = "ron-optional"`
