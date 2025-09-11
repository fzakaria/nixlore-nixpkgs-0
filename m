From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] lib.types: add ronChar type
Date: Thu, 11 Sep 2025 21:52:52 +0000
Message-ID: <442207.patch.7ab50731c00e@nixpkgs.nixlore.dev>
In-Reply-To: <442207@nixpkgs.nixlore.dev>
References: <442207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442207/commits/7ab50731c00eb64d2a484f3d3e4bd3633516c55c
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  6 +++
 lib/tests/modules/ronChar.nix                 | 39 +++++++++++++++++++
 lib/types.nix                                 |  8 ++++
 .../development/option-types.section.md       |  6 +++
 4 files changed, 59 insertions(+)
 create mode 100644 lib/tests/modules/ronChar.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 02f73310dd9b..96adcaecec8b 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -825,6 +825,12 @@ checkConfigError 'Please use.*lib.types.addCheck.*instead' config.adhocFail.foo
 checkConfigError 'A definition for option .* is not of type .*' config.addCheckFail.bar.baz ./v2-check-coherence.nix
 checkConfigOutput '^true$' config.result ./v2-check-coherence.nix
 
+# types.ronChar
+checkConfigOutput '{"_type":"ron-char","value":"a"}' config.validChar ./ronChar.nix
+checkConfigOutput '{"_type":"ron-char","value":"z"}' config.anotherValidChar ./ronChar.nix
+checkConfigError 'A definition for option .* is not of type .RON character.*' config.invalidNotRonChar ./ronChar.nix
+checkConfigError 'A definition for option .* is not of type .RON character.*' config.invalidTooLong ./ronChar.nix
+checkConfigError 'A definition for option .* is not of type .RON character.*' config.invalidEmpty ./ronChar.nix
 
 cat <<EOF
 ====== module tests ======
diff --git a/lib/tests/modules/ronChar.nix b/lib/tests/modules/ronChar.nix
new file mode 100644
index 000000000000..fc9a3f63b3e9
--- /dev/null
+++ b/lib/tests/modules/ronChar.nix
@@ -0,0 +1,39 @@
+{ lib, ... }:
+let
+  # Mock mkChar since lib.ron doesn't exist in this branch yet
+  mkChar = value: {
+    _type = "ron-char";
+    inherit value;
+  };
+in
+{
+  options = {
+    validChar = lib.mkOption {
+      type = lib.types.ronChar;
+    };
+
+    anotherValidChar = lib.mkOption {
+      type = lib.types.ronChar;
+    };
+
+    invalidNotRonChar = lib.mkOption {
+      type = lib.types.ronChar;
+    };
+
+    invalidTooLong = lib.mkOption {
+      type = lib.types.ronChar;
+    };
+
+    invalidEmpty = lib.mkOption {
+      type = lib.types.ronChar;
+    };
+  };
+
+  config = {
+    validChar = mkChar "a";
+    anotherValidChar = mkChar "z";
+    invalidNotRonChar = "a";
+    invalidTooLong = mkChar "ab";
+    invalidEmpty = mkChar "";
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 9da1d2247bc0..c867bca76f9f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1020,6 +1020,14 @@ let
         merge = mergeEqualOption;
       };
 
+      ronChar = mkOptionType {
+        name = "ronChar";
+        description = "RON character";
+        descriptionClass = "noun";
+        check = x: isType "ron-char" x && isString x.value && builtins.stringLength x.value == 1;
+        merge = mergeEqualOption;
+      };
+
       uniq = unique { message = ""; };
 
       unique =
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index d2e0c7299415..9cc53806f9df 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -239,6 +239,12 @@ merging is handled.
 :   A string wrapped using `lib.mkLuaInline`. Allows embedding lua expressions
     inline within generated lua. Multiple definitions cannot be merged.
 
+`types.ronChar`
+
+:   A RON (Rusty Object Notation) character value. This type accepts attribute sets
+    with `_type = "ron-char"` and a `value` field containing a single character string.
+    Use `lib.ron.mkChar` to create values of this type. Multiple definitions cannot be merged.
+
 ## Submodule types {#sec-option-types-submodule}
 
 Submodules are detailed in [Submodule](#section-option-types-submodule).
