From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] lib.types: add ronMapOf type
Date: Thu, 11 Sep 2025 21:52:59 +0000
Message-ID: <442207.patch.9a493b4904c1@nixpkgs.nixlore.dev>
In-Reply-To: <442207@nixpkgs.nixlore.dev>
References: <442207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442207/commits/9a493b4904c10fe870304e91ba0c613db62328dc
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  7 ++
 lib/tests/modules/ronMapOf.nix                | 78 +++++++++++++++
 lib/types.nix                                 | 96 +++++++++++++++++++
 .../development/option-types.section.md       |  7 ++
 4 files changed, 188 insertions(+)
 create mode 100644 lib/tests/modules/ronMapOf.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 8f876d8e024f..94f7f9aba57d 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -844,6 +844,13 @@ checkConfigError 'A definition for option .* is not of type .RON enum, one of "R
 checkConfigError 'A definition for option .* is not of type .RON enum, one of "Point", "Line".*' config.invalidWithValues ./ronEnum.nix
 checkConfigError 'A definition for option .* is not of type .RON enum, one of "Red", "Green", "Blue".*' config.invalidNotRonEnum ./ronEnum.nix
 
+# types.ronMapOf
+checkConfigOutput '{"_type":"ron-map","attrs":\[{"key":"a","value":1},{"key":"b","value":2}\]}' config.validStringIntMap ./ronMapOf.nix
+checkConfigOutput '{"_type":"ron-map","attrs":\[{"key":1,"value":"one"},{"key":2,"value":"two"}\]}' config.validIntStrMap ./ronMapOf.nix
+checkConfigError 'A definition for option .* is not of type .RON map of string to signed integer.*' config.invalidNotRonMap ./ronMapOf.nix
+checkConfigError 'A definition for option .* is not of type .signed integer.*' config.invalidWrongKeyType ./ronMapOf.nix
+checkConfigError 'A definition for option .* is not of type .signed integer.*' config.invalidWrongValueType ./ronMapOf.nix
+
 # types.ronNamedStructOf
 checkConfigOutput '{"_type":"ron-named-struct","name":"Point","value":{"x":10,"y":20}}' config.validPoint ./ronNamedStructOf.nix
 checkConfigOutput '{"_type":"ron-named-struct","name":"Person","value":{"age":"30","name":"Alice"}}' config.validPerson ./ronNamedStructOf.nix
diff --git a/lib/tests/modules/ronMapOf.nix b/lib/tests/modules/ronMapOf.nix
new file mode 100644
index 000000000000..583bc4738c86
--- /dev/null
+++ b/lib/tests/modules/ronMapOf.nix
@@ -0,0 +1,78 @@
+{ lib, ... }:
+let
+  # Mock mkMap since lib.ron doesn't exist in this branch yet
+  mkMap = attrs: {
+    _type = "ron-map";
+    inherit attrs;
+  };
+in
+{
+  options = {
+    validStringIntMap = lib.mkOption {
+      type = lib.types.ronMapOf lib.types.str lib.types.int;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+
+    validIntStrMap = lib.mkOption {
+      type = lib.types.ronMapOf lib.types.int lib.types.str;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+
+    invalidNotRonMap = lib.mkOption {
+      type = lib.types.ronMapOf lib.types.str lib.types.int;
+    };
+
+    invalidWrongKeyType = lib.mkOption {
+      type = lib.types.ronMapOf lib.types.int lib.types.str;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+
+    invalidWrongValueType = lib.mkOption {
+      type = lib.types.ronMapOf lib.types.str lib.types.int;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+  };
+
+  config = {
+    validStringIntMap = mkMap [
+      {
+        key = "a";
+        value = 1;
+      }
+      {
+        key = "b";
+        value = 2;
+      }
+    ];
+    validIntStrMap = mkMap [
+      {
+        key = 1;
+        value = "one";
+      }
+      {
+        key = 2;
+        value = "two";
+      }
+    ];
+    invalidNotRonMap = {
+      a = 1;
+      b = 2;
+    };
+    invalidWrongKeyType = mkMap [
+      {
+        key = "not an int";
+        value = "value";
+      }
+    ];
+    invalidWrongValueType = mkMap [
+      {
+        key = "key";
+        value = "not an int";
+      }
+    ];
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 21d4dea76a1e..5d284dee15da 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1061,6 +1061,102 @@ let
           };
         };
 
+      ronMapOf =
+        keyType: valueType:
+        mkOptionType rec {
+          name = "ronMapOf";
+          description = "RON map of ${
+            optionDescriptionPhrase (class: class == "noun" || class == "composite") keyType
+          } to ${optionDescriptionPhrase (class: class == "noun" || class == "composite") valueType}";
+          descriptionClass = "composite";
+          check =
+            x:
+            isType "ron-map" x
+            && isList x.attrs
+            && builtins.all (pair: isAttrs pair && pair ? key && pair ? value) x.attrs;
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
+                  # Merge each key-value pair
+                  allPairs = concatLists (map (def: def.value.attrs) defs);
+                  # Merge keys
+                  keyEvals = filter (x: x.optionalValue ? value) (
+                    imap1 (
+                      idx: pair:
+                      mergeDefinitions (loc ++ [ "[pair ${toString idx}].key" ]) keyType [
+                        {
+                          file = "<generated>";
+                          value = pair.key;
+                        }
+                      ]
+                    ) allPairs
+                  );
+                  # Merge values
+                  valueEvals = filter (x: x.optionalValue ? value) (
+                    imap1 (
+                      idx: pair:
+                      mergeDefinitions (loc ++ [ "[pair ${toString idx}].value" ]) valueType [
+                        {
+                          file = "<generated>";
+                          value = pair.value;
+                        }
+                      ]
+                    ) allPairs
+                  );
+                  mergedPairs = lib.lists.zipListsWith (keyEval: valueEval: {
+                    key = keyEval.optionalValue.value or keyEval.mergedValue;
+                    value = valueEval.optionalValue.value or valueEval.mergedValue;
+                  }) keyEvals valueEvals;
+                in
+                {
+                  headError = null;
+                  value = {
+                    _type = "ron-map";
+                    attrs = mergedPairs;
+                  };
+                  valueMeta.pairs = lib.lists.zipListsWith (keyEval: valueEval: {
+                    key = keyEval.checkedAndMerged.valueMeta;
+                    value = valueEval.checkedAndMerged.valueMeta;
+                  }) keyEvals valueEvals;
+                };
+          };
+          functor = defaultFunctor name // {
+            payload = {
+              inherit keyType valueType;
+            };
+            type = payload: types.ronMapOf payload.keyType payload.valueType;
+            binOp =
+              a: b:
+              let
+                mergedKeyType = a.keyType.typeMerge b.keyType.functor;
+                mergedValueType = a.valueType.typeMerge b.valueType.functor;
+              in
+              if mergedKeyType != null && mergedValueType != null then
+                {
+                  keyType = mergedKeyType;
+                  valueType = mergedValueType;
+                }
+              else
+                null;
+          };
+          nestedTypes.keyType = keyType;
+          nestedTypes.valueType = valueType;
+        };
+
       ronNamedStructOf =
         elemType:
         let
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index a2fe257be28a..6ea2616883fa 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -261,6 +261,13 @@ merging is handled.
     to create values of this type. Similar to `types.enum` but for RON enum values.
     Multiple definitions cannot be merged.
 
+`types.ronMapOf` *`keyType`* *`valueType`*
+
+:   A RON map of *`keyType`* to *`valueType`*. This type accepts attribute sets with `_type = "ron-map"`
+    and an `attrs` field containing a list of key-value pairs, where each pair is an attribute set with
+    `key` and `value` fields. Multiple definitions are concatenated. Use `lib.ron.mkMap` to create values
+    of this type, e.g. `types.ronMapOf str int`.
+
 `types.ronNamedStructOf` *`elemType`*
 
 :   A RON named struct where all fields are of *`elemType`* type. This type accepts attribute sets with
