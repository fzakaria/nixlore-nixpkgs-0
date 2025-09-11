From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] lib.types: add ronEnum type
Date: Thu, 11 Sep 2025 21:52:54 +0000
Message-ID: <442207.patch.6b1a4aacbf73@nixpkgs.nixlore.dev>
In-Reply-To: <442207@nixpkgs.nixlore.dev>
References: <442207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442207/commits/6b1a4aacbf734a63fbdca57cfc692d5d62c74f1b
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  7 ++
 lib/tests/modules/ronEnum.nix                 | 70 +++++++++++++++++++
 lib/types.nix                                 | 25 +++++++
 .../development/option-types.section.md       |  8 +++
 4 files changed, 110 insertions(+)
 create mode 100644 lib/tests/modules/ronEnum.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index bb0c0201e880..81c0d6b5f546 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -837,6 +837,13 @@ checkConfigError 'A definition for option .* is not of type .RON character.*' co
 checkConfigError 'A definition for option .* is not of type .RON character.*' config.invalidTooLong ./ronChar.nix
 checkConfigError 'A definition for option .* is not of type .RON character.*' config.invalidEmpty ./ronChar.nix
 
+# types.ronEnum
+checkConfigOutput '{"_type":"ron-enum","variant":"Red"}' config.validRed ./ronEnum.nix
+checkConfigOutput '{"_type":"ron-enum","variant":"Green"}' config.validGreen ./ronEnum.nix
+checkConfigError 'A definition for option .* is not of type .RON enum, one of "Red", "Green", "Blue".*' config.invalidVariant ./ronEnum.nix
+checkConfigError 'A definition for option .* is not of type .RON enum, one of "Point", "Line".*' config.invalidWithValues ./ronEnum.nix
+checkConfigError 'A definition for option .* is not of type .RON enum, one of "Red", "Green", "Blue".*' config.invalidNotRonEnum ./ronEnum.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/ronEnum.nix b/lib/tests/modules/ronEnum.nix
new file mode 100644
index 000000000000..5cf131529549
--- /dev/null
+++ b/lib/tests/modules/ronEnum.nix
@@ -0,0 +1,70 @@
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
+    validRed = lib.mkOption {
+      type = lib.types.ronEnum [
+        "Red"
+        "Green"
+        "Blue"
+      ];
+    };
+
+    validGreen = lib.mkOption {
+      type = lib.types.ronEnum [
+        "Red"
+        "Green"
+        "Blue"
+      ];
+    };
+
+    invalidVariant = lib.mkOption {
+      type = lib.types.ronEnum [
+        "Red"
+        "Green"
+        "Blue"
+      ];
+    };
+
+    invalidWithValues = lib.mkOption {
+      type = lib.types.ronEnum [
+        "Point"
+        "Line"
+      ];
+    };
+
+    invalidNotRonEnum = lib.mkOption {
+      type = lib.types.ronEnum [
+        "Red"
+        "Green"
+        "Blue"
+      ];
+    };
+  };
+
+  config = {
+    validRed = mkEnum { variant = "Red"; };
+    validGreen = mkEnum { variant = "Green"; };
+    invalidVariant = mkEnum { variant = "Yellow"; };
+    invalidWithValues = mkEnum {
+      variant = "Point";
+      values = [
+        10
+        20
+      ];
+    };
+    invalidNotRonEnum = "Red";
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 95eff9e66605..9fe300fb1037 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1036,6 +1036,31 @@ let
         merge = mergeEqualOption;
       };
 
+      ronEnum =
+        variants:
+        let
+          inherit (lib.lists) unique;
+          show = v: ''"${v}"'';
+        in
+        mkOptionType rec {
+          name = "ronEnum";
+          description =
+            if variants == [ ] then
+              "impossible (empty RON enum)"
+            else if builtins.length variants == 1 then
+              "RON enum variant ${show (builtins.head variants)} (singular enum)"
+            else
+              "RON enum, one of ${concatMapStringsSep ", " show variants}";
+          descriptionClass = if builtins.length variants < 2 then "noun" else "conjunction";
+          check = x: isType "ron-enum" x && isString x.variant && !(x ? values) && elem x.variant variants;
+          merge = mergeEqualOption;
+          functor = defaultFunctor name // {
+            payload = { inherit variants; };
+            type = payload: types.ronEnum payload.variants;
+            binOp = a: b: { variants = unique (a.variants ++ b.variants); };
+          };
+        };
+
       uniq = unique { message = ""; };
 
       unique =
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 5c7693add3db..0b0ee731bfb1 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -253,6 +253,14 @@ merging is handled.
     with `_type = "ron-char"` and a `value` field containing a single character string.
     Use `lib.ron.mkChar` to create values of this type. Multiple definitions cannot be merged.
 
+`types.ronEnum` *`variants`*
+
+:   A RON (Rusty Object Notation) enum value restricted to simple variants (without associated data).
+    This type accepts attribute sets with `_type = "ron-enum"`, a `variant` field containing one
+    of the allowed variant names from *`variants`*, and no `values` field. Use `lib.ron.mkEnum`
+    to create values of this type. Similar to `types.enum` but for RON enum values.
+    Multiple definitions cannot be merged.
+
 ## Submodule types {#sec-option-types-submodule}
 
 Submodules are detailed in [Submodule](#section-option-types-submodule).
