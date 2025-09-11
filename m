From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] lib.types: add ronTupleOf type
Date: Thu, 11 Sep 2025 21:52:57 +0000
Message-ID: <442207.patch.f258a67b1d43@nixpkgs.nixlore.dev>
In-Reply-To: <442207@nixpkgs.nixlore.dev>
References: <442207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442207/commits/f258a67b1d43424a3b38a82e8a2cc3d1a4b19f64
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  7 ++
 lib/tests/modules/ronTupleOf.nix              | 62 +++++++++++++++
 lib/types.nix                                 | 78 +++++++++++++++++++
 .../development/option-types.section.md       |  7 ++
 4 files changed, 154 insertions(+)
 create mode 100644 lib/tests/modules/ronTupleOf.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 95f3ae36e80c..1771ef36fbdf 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -859,6 +859,13 @@ checkConfigError 'A definition for option .* is not of type .RON tuple enum with
 checkConfigError 'A definition for option .* is not of type .signed integer.*' config.invalidWrongType ./ronTupleEnumOf.nix
 checkConfigError 'A definition for option .* is not of type .RON tuple enum with 2 signed integer values, one of "Point", "Line".*' config.invalidNotRonEnum ./ronTupleEnumOf.nix
 
+# types.ronTupleOf
+checkConfigOutput '{"_type":"ron-tuple","values":\[1,2,3\]}' config.validTuple ./ronTupleOf.nix
+checkConfigOutput '{"_type":"ron-tuple","values":\[10,20\]}' config.anotherValidTuple ./ronTupleOf.nix
+checkConfigError 'A definition for option .* is not of type .RON tuple of 3 signed integer.*' config.invalidNotRonTuple ./ronTupleOf.nix
+checkConfigError 'A definition for option .* is not of type .RON tuple of 3 signed integer.*' config.invalidWrongSize ./ronTupleOf.nix
+checkConfigError 'A definition for option .* is not of type .signed integer.*' config.invalidWrongType ./ronTupleOf.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/ronTupleOf.nix b/lib/tests/modules/ronTupleOf.nix
new file mode 100644
index 000000000000..86ade94b9447
--- /dev/null
+++ b/lib/tests/modules/ronTupleOf.nix
@@ -0,0 +1,62 @@
+{ lib, ... }:
+let
+  # Mock mkTuple since lib.ron doesn't exist in this branch yet
+  mkTuple = values: {
+    _type = "ron-tuple";
+    inherit values;
+  };
+in
+{
+  options = {
+    validTuple = lib.mkOption {
+      type = lib.types.ronTupleOf lib.types.int 3;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+
+    anotherValidTuple = lib.mkOption {
+      type = lib.types.ronTupleOf lib.types.int 2;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+
+    invalidNotRonTuple = lib.mkOption {
+      type = lib.types.ronTupleOf lib.types.int 3;
+    };
+
+    invalidWrongSize = lib.mkOption {
+      type = lib.types.ronTupleOf lib.types.int 3;
+    };
+
+    invalidWrongType = lib.mkOption {
+      type = lib.types.ronTupleOf lib.types.int 2;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+  };
+
+  config = {
+    validTuple = mkTuple [
+      1
+      2
+      3
+    ];
+    anotherValidTuple = mkTuple [
+      10
+      20
+    ];
+    invalidNotRonTuple = [
+      1
+      2
+      3
+    ];
+    invalidWrongSize = mkTuple [
+      1
+      2
+    ];
+    invalidWrongType = mkTuple [
+      "a"
+      "b"
+    ];
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index cd7b91605cd5..f4aa380828c3 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1209,6 +1209,84 @@ let
           nestedTypes.elemType = elemType;
         };
 
+      ronTupleOf =
+        elemType: size:
+        mkOptionType rec {
+          name = "ronTupleOf";
+          description = "RON tuple of ${toString size} ${
+            optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType
+          }";
+          descriptionClass = "composite";
+          check = x: isType "ron-tuple" x && isList x.values && builtins.length x.values == size;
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
+                # Reconstruct the tuple with merged values
+                mergedValues = map (x: x.optionalValue.value or x.mergedValue) evals;
+              in
+              {
+                inherit headError;
+                value = {
+                  _type = "ron-tuple";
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
+          substSubModules = m: ronTupleOf (elemType.substSubModules m) size;
+          functor = defaultFunctor name // {
+            payload = {
+              inherit elemType size;
+            };
+            type = payload: types.ronTupleOf payload.elemType payload.size;
+            binOp =
+              a: b:
+              let
+                mergedElemType = a.elemType.typeMerge b.elemType.functor;
+              in
+              if a.size == b.size && mergedElemType != null then
+                {
+                  elemType = mergedElemType;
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
index 767fc8aa2129..1a2b9892ba2e 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -277,6 +277,13 @@ merging is handled.
     *`size`* elements. Multiple definitions cannot be merged. Use `lib.ron.mkEnum` to create
     values of this type, e.g. `types.ronTupleEnumOf int [ "Point" "Line" ] 2`.
 
+`types.ronTupleOf` *`elemType`* *`size`*
+
+:   A RON tuple where all *`size`* values are of *`elemType`* type. This type accepts attribute sets
+    with `_type = "ron-tuple"` and a `values` field containing exactly *`size`* elements. Multiple
+    definitions cannot be merged. Use `lib.ron.mkTuple` to create values of this type, e.g.
+    `types.ronTupleOf int 3`.
+
 ## Submodule types {#sec-option-types-submodule}
 
 Submodules are detailed in [Submodule](#section-option-types-submodule).
