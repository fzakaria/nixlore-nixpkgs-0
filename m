From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] lib.types: add ronOptionalOf type
Date: Thu, 11 Sep 2025 21:52:56 +0000
Message-ID: <442207.patch.883cbc2ef1d9@nixpkgs.nixlore.dev>
In-Reply-To: <442207@nixpkgs.nixlore.dev>
References: <442207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442207/commits/883cbc2ef1d99c607552c47655d659f3a9b92dc7
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  7 +++
 lib/tests/modules/ronOptionalOf.nix           | 44 ++++++++++++++++++
 lib/types.nix                                 | 46 +++++++++++++++++++
 .../development/option-types.section.md       |  8 ++++
 4 files changed, 105 insertions(+)
 create mode 100644 lib/tests/modules/ronOptionalOf.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 11a99086eb01..95f3ae36e80c 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -844,6 +844,13 @@ checkConfigError 'A definition for option .* is not of type .RON enum, one of "R
 checkConfigError 'A definition for option .* is not of type .RON enum, one of "Point", "Line".*' config.invalidWithValues ./ronEnum.nix
 checkConfigError 'A definition for option .* is not of type .RON enum, one of "Red", "Green", "Blue".*' config.invalidNotRonEnum ./ronEnum.nix
 
+# types.ronOptionalOf
+checkConfigOutput '{"_type":"ron-optional","value":null}' config.validNone ./ronOptionalOf.nix
+checkConfigOutput '{"_type":"ron-optional","value":42}' config.validSome ./ronOptionalOf.nix
+checkConfigError 'A definition for option .* is not of type .RON optional of signed integer.*' config.invalidNotRonOptional ./ronOptionalOf.nix
+checkConfigError 'A definition for option .* is not of type .RON optional of signed integer.*' config.invalidWrongType ./ronOptionalOf.nix
+checkConfigError 'The option .* is defined both None and Some' config.invalidMixed ./ronOptionalOf.nix
+
 # types.ronTupleEnumOf
 checkConfigOutput '{"_type":"ron-enum","values":\[10,20\],"variant":"Point"}' config.validPoint ./ronTupleEnumOf.nix
 checkConfigOutput '{"_type":"ron-enum","values":\[0,100\],"variant":"Line"}' config.validLine ./ronTupleEnumOf.nix
diff --git a/lib/tests/modules/ronOptionalOf.nix b/lib/tests/modules/ronOptionalOf.nix
new file mode 100644
index 000000000000..be5d772946a6
--- /dev/null
+++ b/lib/tests/modules/ronOptionalOf.nix
@@ -0,0 +1,44 @@
+{ lib, ... }:
+let
+  # Mock mkOptional since lib.ron doesn't exist in this branch yet
+  mkOptional = value: {
+    _type = "ron-optional";
+    inherit value;
+  };
+in
+{
+  options = {
+    validNone = lib.mkOption {
+      type = lib.types.ronOptionalOf lib.types.int;
+    };
+
+    validSome = lib.mkOption {
+      type = lib.types.ronOptionalOf lib.types.int;
+      # Force evaluation for testing
+      apply = v: builtins.deepSeq v v;
+    };
+
+    invalidNotRonOptional = lib.mkOption {
+      type = lib.types.ronOptionalOf lib.types.int;
+    };
+
+    invalidWrongType = lib.mkOption {
+      type = lib.types.ronOptionalOf lib.types.int;
+    };
+
+    invalidMixed = lib.mkOption {
+      type = lib.types.ronOptionalOf lib.types.int;
+    };
+  };
+
+  config = {
+    validNone = mkOptional null;
+    validSome = mkOptional 42;
+    invalidNotRonOptional = 42;
+    invalidWrongType = mkOptional "not an int";
+    invalidMixed = lib.mkMerge [
+      (mkOptional null)
+      (mkOptional 10)
+    ];
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 52941a58a0b3..cd7b91605cd5 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1061,6 +1061,52 @@ let
           };
         };
 
+      ronOptionalOf =
+        elemType:
+        mkOptionType rec {
+          name = "ronOptionalOf";
+          description = "RON optional of ${
+            optionDescriptionPhrase (class: class == "noun" || class == "conjunction") elemType
+          }";
+          descriptionClass = "conjunction";
+          check = x: isType "ron-optional" x && (x.value == null || elemType.check x.value);
+          merge =
+            loc: defs:
+            let
+              nrNones = count (def: def.value.value == null) defs;
+            in
+            if nrNones == length defs then
+              {
+                _type = "ron-optional";
+                value = null;
+              }
+            else if nrNones != 0 then
+              throw "The option `${showOption loc}` is defined both None and Some, in ${showFiles (getFiles defs)}."
+            else
+              let
+                # Extract the inner values and merge them
+                innerDefs = map (def: def // { value = def.value.value; }) defs;
+                mergedValue = elemType.merge loc innerDefs;
+              in
+              {
+                _type = "ron-optional";
+                value = mergedValue;
+              };
+          emptyValue = {
+            value = {
+              _type = "ron-optional";
+              value = null;
+            };
+          };
+          getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "value" ]);
+          inherit (elemType) getSubModules;
+          substSubModules = m: ronOptionalOf (elemType.substSubModules m);
+          functor = elemTypeFunctor name { inherit elemType; } // {
+            type = payload: types.ronOptionalOf payload.elemType;
+          };
+          nestedTypes.elemType = elemType;
+        };
+
       ronTupleEnumOf =
         elemType: variants: size:
         let
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index ec76e021d16a..767fc8aa2129 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -261,6 +261,14 @@ merging is handled.
     to create values of this type. Similar to `types.enum` but for RON enum values.
     Multiple definitions cannot be merged.
 
+`types.ronOptionalOf` *`elemType`*
+
+:   RON optional of *`elemType`* type. This type accepts attribute sets with `_type = "ron-optional"`
+    and a `value` field that is either `null` (representing `None`) or a value of type *`elemType`*
+    (representing `Some`). If all definitions are `None`, the merged value is `None`. If any
+    definitions are `Some`, they must all be `Some` and their values are merged through *`elemType`*.
+    Use `lib.ron.mkOptional` to create values of this type, e.g. `types.ronOptionalOf int`.
+
 `types.ronTupleEnumOf` *`elemType`* *`variants`* *`size`*
 
 :   A RON (Rusty Object Notation) tuple enum where all tuple values are of *`elemType`* type.
