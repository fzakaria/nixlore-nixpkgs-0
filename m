From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] lib.types: add ronTupleEnumOf type
Date: Thu, 11 Sep 2025 21:52:55 +0000
Message-ID: <442207.patch.d1676a0bc421@nixpkgs.nixlore.dev>
In-Reply-To: <442207@nixpkgs.nixlore.dev>
References: <442207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442207/commits/d1676a0bc421e8a55181836a106611e81442f3bc
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |   8 ++
 lib/tests/modules/ronTupleEnumOf.nix          |  86 +++++++++++++++
 lib/types.nix                                 | 102 ++++++++++++++++++
 .../development/option-types.section.md       |   8 ++
 4 files changed, 204 insertions(+)
 create mode 100644 lib/tests/modules/ronTupleEnumOf.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 81c0d6b5f546..11a99086eb01 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -844,6 +844,14 @@ checkConfigError 'A definition for option .* is not of type .RON enum, one of "R
 checkConfigError 'A definition for option .* is not of type .RON enum, one of "Point", "Line".*' config.invalidWithValues ./ronEnum.nix
 checkConfigError 'A definition for option .* is not of type .RON enum, one of "Red", "Green", "Blue".*' config.invalidNotRonEnum ./ronEnum.nix
 
+# types.ronTupleEnumOf
+checkConfigOutput '{"_type":"ron-enum","values":\[10,20\],"variant":"Point"}' config.validPoint ./ronTupleEnumOf.nix
+checkConfigOutput '{"_type":"ron-enum","values":\[0,100\],"variant":"Line"}' config.validLine ./ronTupleEnumOf.nix
+checkConfigError 'A definition for option .* is not of type .RON tuple enum with 2 signed integer values, one of "Point", "Line".*' config.invalidWrongVariant ./ronTupleEnumOf.nix
+checkConfigError 'A definition for option .* is not of type .RON tuple enum with 2 signed integer values, one of "Point", "Line".*' config.invalidWrongSize ./ronTupleEnumOf.nix
+checkConfigError 'A definition for option .* is not of type .signed integer.*' config.invalidWrongType ./ronTupleEnumOf.nix
+checkConfigError 'A definition for option .* is not of type .RON tuple enum with 2 signed integer values, one of "Point", "Line".*' config.invalidNotRonEnum ./ronTupleEnumOf.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/ronTupleEnumOf.nix b/lib/tests/modules/ronTupleEnumOf.nix
new file mode 100644
index 000000000000..07ed6cc9c932
--- /dev/null
+++ b/lib/tests/modules/ronTupleEnumOf.nix
@@ -0,0 +1,86 @@
+{ lib, ... }:
+let
+  # Mock mkEnum since lib.ron doesn't exist in this branch yet
+  mkEnum =
+    {
+      variant,
+      values ? [ ],
+    }:
+    {
+      _type = "ron-enum";
+      inherit variant;
+    }
+    // lib.optionalAttrs (values != [ ]) { inherit values; };
+in
+{
+  options = {
+    validPoint = lib.mkOption {
+      type = lib.types.ronTupleEnumOf lib.types.int [ "Point" "Line" ] 2;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+
+    validLine = lib.mkOption {
+      type = lib.types.ronTupleEnumOf lib.types.int [ "Point" "Line" ] 2;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+
+    invalidWrongVariant = lib.mkOption {
+      type = lib.types.ronTupleEnumOf lib.types.int [ "Point" "Line" ] 2;
+    };
+
+    invalidWrongSize = lib.mkOption {
+      type = lib.types.ronTupleEnumOf lib.types.int [ "Point" "Line" ] 2;
+    };
+
+    invalidWrongType = lib.mkOption {
+      type = lib.types.ronTupleEnumOf lib.types.int [ "Point" "Line" ] 2;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+
+    invalidNotRonEnum = lib.mkOption {
+      type = lib.types.ronTupleEnumOf lib.types.int [ "Point" "Line" ] 2;
+    };
+  };
+
+  config = {
+    validPoint = mkEnum {
+      variant = "Point";
+      values = [
+        10
+        20
+      ];
+    };
+    validLine = mkEnum {
+      variant = "Line";
+      values = [
+        0
+        100
+      ];
+    };
+    invalidWrongVariant = mkEnum {
+      variant = "Circle";
+      values = [
+        5
+        5
+      ];
+    };
+    invalidWrongSize = mkEnum {
+      variant = "Point";
+      values = [ 10 ];
+    };
+    invalidWrongType = mkEnum {
+      variant = "Point";
+      values = [
+        "a"
+        "b"
+      ];
+    };
+    invalidNotRonEnum = [
+      10
+      20
+    ];
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 9fe300fb1037..52941a58a0b3 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1061,6 +1061,108 @@ let
           };
         };
 
+      ronTupleEnumOf =
+        elemType: variants: size:
+        let
+          inherit (lib.lists) unique;
+          show = v: ''"${v}"'';
+        in
+        mkOptionType rec {
+          name = "ronTupleEnumOf";
+          description =
+            if variants == [ ] then
+              "impossible (empty RON tuple enum with ${toString size} ${
+                optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType
+              } values)"
+            else if builtins.length variants == 1 then
+              "RON tuple enum variant ${show (builtins.head variants)} with ${toString size} ${
+                optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType
+              } values (singular enum)"
+            else
+              "RON tuple enum with ${toString size} ${
+                optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType
+              } values, one of ${concatMapStringsSep ", " show variants}";
+          descriptionClass = if builtins.length variants < 2 then "noun" else "conjunction";
+          check =
+            x:
+            isType "ron-enum" x
+            && isString x.variant
+            && x ? values
+            && isList x.values
+            && builtins.length x.values == size
+            && elem x.variant variants;
+          merge = {
+            __functor =
+              self: loc: defs:
+              (self.v2 { inherit loc defs; }).value;
+            v2 =
+              { loc, defs }:
+              let
+                headError = checkDefsForError check loc defs;
+                # Merge each value in the tuple through elemType
+                evals = filter (x: x.optionalValue ? value) (
+                  concatLists (
+                    imap1 (
+                      n: def:
+                      imap1 (
+                        m: def':
+                        mergeDefinitions (loc ++ [ "[definition ${toString n}-entry ${toString m}]" ]) elemType [
+                          {
+                            inherit (def) file;
+                            value = def';
+                          }
+                        ]
+                      ) def.value.values
+                    ) defs
+                  )
+                );
+                # Reconstruct the enum value with merged values
+                mergedValues = map (x: x.optionalValue.value or x.mergedValue) evals;
+                firstDef = builtins.head defs;
+              in
+              {
+                inherit headError;
+                value = {
+                  _type = "ron-enum";
+                  variant = firstDef.value.variant;
+                  values = mergedValues;
+                };
+                valueMeta.values = map (v: v.checkedAndMerged.valueMeta) evals;
+              };
+          };
+          getSubOptions =
+            prefix:
+            elemType.getSubOptions (
+              prefix
+              ++ [
+                "values"
+                "*"
+              ]
+            );
+          inherit (elemType) getSubModules;
+          substSubModules = m: ronTupleEnumOf (elemType.substSubModules m) variants size;
+          functor = defaultFunctor name // {
+            payload = {
+              inherit elemType variants size;
+            };
+            type = payload: types.ronTupleEnumOf payload.elemType payload.variants payload.size;
+            binOp =
+              a: b:
+              let
+                mergedElemType = a.elemType.typeMerge b.elemType.functor;
+              in
+              if a.size == b.size && mergedElemType != null then
+                {
+                  elemType = mergedElemType;
+                  variants = unique (a.variants ++ b.variants);
+                  inherit (a) size;
+                }
+              else
+                null;
+          };
+          nestedTypes.elemType = elemType;
+        };
+
       uniq = unique { message = ""; };
 
       unique =
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 0b0ee731bfb1..ec76e021d16a 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -261,6 +261,14 @@ merging is handled.
     to create values of this type. Similar to `types.enum` but for RON enum values.
     Multiple definitions cannot be merged.
 
+`types.ronTupleEnumOf` *`elemType`* *`variants`* *`size`*
+
+:   A RON (Rusty Object Notation) tuple enum where all tuple values are of *`elemType`* type.
+    This type accepts attribute sets with `_type = "ron-enum"`, a `variant` field containing
+    one of the allowed variant names from *`variants`*, and a `values` field containing exactly
+    *`size`* elements. Multiple definitions cannot be merged. Use `lib.ron.mkEnum` to create
+    values of this type, e.g. `types.ronTupleEnumOf int [ "Point" "Line" ] 2`.
+
 ## Submodule types {#sec-option-types-submodule}
 
 Submodules are detailed in [Submodule](#section-option-types-submodule).
