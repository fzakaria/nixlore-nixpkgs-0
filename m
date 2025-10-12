From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types: add arrayOf type
Date: Sun, 12 Oct 2025 23:33:23 +0000
Message-ID: <451499.patch.26b3346c93d1@nixpkgs.nixlore.dev>
In-Reply-To: <451499@nixpkgs.nixlore.dev>
References: <451499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451499/commits/26b3346c93d1dbed8788d8531379405462369d8d
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          | 10 ++++
 lib/tests/modules/types-arrayOf.nix           | 52 +++++++++++++++++++
 lib/types.nix                                 | 13 +++++
 .../development/option-types.section.md       |  6 +++
 4 files changed, 81 insertions(+)
 create mode 100644 lib/tests/modules/types-arrayOf.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 5cd781752317..2d81555420bb 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -265,6 +265,16 @@ checkConfigOutput '^42$' config.value ./declare-oneOf.nix ./define-value-int-pos
 checkConfigOutput '^\[\]$' config.value ./declare-oneOf.nix ./define-value-list.nix
 checkConfigOutput '^"24"$' config.value ./declare-oneOf.nix ./define-value-string.nix
 
+# Check arrayOf types
+# success case with correct size
+checkConfigOutput '^\[1,2,3\]$' config.simpleArray ./types-arrayOf.nix
+# success case with composite types
+checkConfigOutput '^\[\["a","b"\],\["c","d"\]\]$' config.compositeArray ./types-arrayOf.nix
+# error case with wrong size
+checkConfigError 'A definition for option .* is not of type .*fixed-length list of 2.*. Definition values:' config.wrongSize ./types-arrayOf.nix
+# error case with wrong element type
+checkConfigError 'A definition for option .wrongType\..* is not of type .signed integer..*Definition values:' config.wrongType ./types-arrayOf.nix
+
 # Check mkForce without submodules.
 set -- config.enable ./declare-enable.nix ./define-enable.nix
 checkConfigOutput '^true$' "$@"
diff --git a/lib/tests/modules/types-arrayOf.nix b/lib/tests/modules/types-arrayOf.nix
new file mode 100644
index 000000000000..19a31280e180
--- /dev/null
+++ b/lib/tests/modules/types-arrayOf.nix
@@ -0,0 +1,52 @@
+{ lib, ... }:
+{
+  options = {
+    simpleArray = lib.mkOption {
+      type = lib.types.arrayOf lib.types.int 3;
+      apply = v: builtins.deepSeq v v;
+    };
+
+    compositeArray = lib.mkOption {
+      type = lib.types.arrayOf (lib.types.listOf lib.types.str) 2;
+      apply = v: builtins.deepSeq v v;
+    };
+
+    wrongSize = lib.mkOption {
+      type = lib.types.arrayOf lib.types.int 2;
+      apply = v: builtins.deepSeq v v;
+    };
+
+    wrongType = lib.mkOption {
+      type = lib.types.arrayOf lib.types.int 3;
+      apply = v: builtins.deepSeq v v;
+    };
+  };
+
+  config = {
+    simpleArray = [
+      1
+      2
+      3
+    ];
+    compositeArray = [
+      [
+        "a"
+        "b"
+      ]
+      [
+        "c"
+        "d"
+      ]
+    ];
+    wrongSize = [
+      1
+      2
+      3
+    ];
+    wrongType = [
+      1
+      2
+      "three"
+    ];
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index d1220e18828d..788053ab4c91 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -766,6 +766,19 @@ let
           substSubModules = m: nonEmptyListOf (elemType.substSubModules m);
         };
 
+      arrayOf =
+        elemType: size:
+        let
+          list = addCheck (types.listOf elemType) (l: length l == size);
+        in
+        list
+        // {
+          description = "fixed-length list of ${toString size} ${
+            optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType
+          }";
+          substSubModules = m: arrayOf (elemType.substSubModules m) size;
+        };
+
       attrsOf = elemType: attrsWith { inherit elemType; };
 
       # A version of attrsOf that's lazy in its values at the expense of
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index b7b9f04acd95..0a8f65da0101 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -398,6 +398,12 @@ Composed types are types that take a type as parameter. `listOf
 :   A list of *`t`* type, e.g. `types.listOf
           int`. Multiple definitions are merged with list concatenation.
 
+`types.arrayOf` *`t`* *`size`*
+
+:   A fixed-length list of exactly *`size`* elements of *`t`* type, e.g.
+    `types.arrayOf types.int 3`. Multiple definitions are merged with list
+    concatenation, but the resulting list must have exactly *`size`* elements.
+
 `types.attrsOf` *`t`*
 
 :   An attribute set of where all the values are of *`t`* type. Multiple
