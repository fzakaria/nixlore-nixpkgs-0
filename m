From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/48] lib/tests/modules/option-types-extending: init
Date: Tue, 30 Sep 2025 17:03:11 +0000
Message-ID: <447536.patch.854956d49738@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/854956d49738a1545ad0405d593438cb46b1dac5
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                        | 27 ++++++++
 lib/tests/modules/option-type-extending.nix | 69 +++++++++++++++++++++
 2 files changed, 96 insertions(+)
 create mode 100644 lib/tests/modules/option-type-extending.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 5cd781752317..c40adf48adf1 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -469,6 +469,33 @@ checkConfigError 'infinite recursion encountered' config.nonLazyResult ./lazy-at
 checkConfigOutput '^"mergedName.<id>.nested"$' config.result ./name-merge-attrsWith-1.nix
 checkConfigError 'The option .mergedName. in .*\.nix. is already declared in .*\.nix' config.mergedName ./name-merge-attrsWith-2.nix
 
+# Check option type extending
+checkConfigOutput '^"simple"$' options.simpleOption.type.name ./option-type-extending.nix
+
+checkConfigOutput '^"description-based"$' options.descriptionBasedOption.type.name ./option-type-extending.nix
+checkConfigOutput '^"description-based"$' options.descriptionBasedOption.type.description ./option-type-extending.nix
+
+checkConfigOutput '^"parametric-name-suffix"$' options.parametricOption.type.name ./option-type-extending.nix
+checkConfigOutput '^"parametric"$' options.parametricOption.type.description ./option-type-extending.nix
+
+checkConfigOutput '^"parametricUncall-too-name-suffix"$' options.parametricUncallOption.type.name ./option-type-extending.nix
+checkConfigOutput '^"parametricUncall"$' options.parametricUncallOption.type.description ./option-type-extending.nix
+
+checkConfigOutput '^"extendedParametric"$' options.extendedParametricOption.type.name ./option-type-extending.nix
+checkConfigOutput '^"extendedParametric-description-suffix"$' options.extendedParametricOption.type.description ./option-type-extending.nix
+
+checkConfigOutput '^"extendedParametricUncall"$' options.extendedParametricUncallOption.type.name ./option-type-extending.nix
+checkConfigOutput '^"extendedParametricUncall-description-suffix"$' options.extendedParametricUncallOption.type.description ./option-type-extending.nix
+
+checkConfigOutput '^"simple"$' options.simpleUncallOption.type.name ./option-type-extending.nix
+
+checkConfigOutput '^"description-based"$' options.descriptionBasedUncallOption.type.name ./option-type-extending.nix
+
+checkConfigOutput '^"extendedSimple \(extended simple\)"$' options.extendedSimpleOption.type.name ./option-type-extending.nix
+
+checkConfigOutput '^"description-based-extendedDescription"$' options.extendedDescriptionOption.type.name ./option-type-extending.nix
+checkConfigOutput '^"description-based-extendedDescription"$' options.extendedDescriptionOption.type.description ./option-type-extending.nix
+
 # Test type.functor.wrapped deprecation warning
 # should emit the warning on:
 # - merged types
diff --git a/lib/tests/modules/option-type-extending.nix b/lib/tests/modules/option-type-extending.nix
new file mode 100644
index 000000000000..d3e8ca03e087
--- /dev/null
+++ b/lib/tests/modules/option-type-extending.nix
@@ -0,0 +1,69 @@
+{ lib, ... }:
+{
+  options =
+    let
+      # simple option type with no arguments
+      simpleType = lib.mkOptionType {
+        name = "simple";
+      };
+
+      # option type that depends on `self`
+      descriptionBasedType = lib.mkOptionType (self: {
+        name = self.description;
+        description = "description-based";
+      });
+
+      # option type that accepts additional arguments
+      parametricType =
+        (lib.mkOptionType (
+          self: namePart: suffix: {
+            name = self.description + suffix;
+            description = namePart;
+          }
+        ))
+          "parametric"
+          "-name-suffix";
+
+      # `__constructor__` testing for different types
+      simpleUncall = simpleType.__constructor__;
+      descriptionBasedUncall = descriptionBasedType.__constructor__;
+      parametricUncall = parametricType.__constructor__ "parametricUncall" "-too-name-suffix";
+
+      # extend testing on `__constructor__`'ed parametric type
+      extendedParametricType = (parametricType.__constructor__ "extendedParametric" "fake").extend (
+        final: prev: {
+          name = prev.description;
+          description = prev.description + "-description-suffix";
+        }
+      );
+
+      # Testing `__constructor__` after extend
+      extendedParametricUncall = extendedParametricType.__constructor__ "extendedParametricUncall" "fake";
+
+      # extend on simple and description-based types
+      extendedSimpleType = simpleType.extend (
+        final: prev: {
+          name = "extendedSimple (extended ${prev.name})";
+        }
+      );
+
+      extendedDescriptionType = descriptionBasedType.extend (
+        final: prev: {
+          description = prev.description + "-extendedDescription";
+        }
+      );
+
+    in
+    {
+      simpleOption = lib.mkOption { type = simpleType; };
+      descriptionBasedOption = lib.mkOption { type = descriptionBasedType; };
+      parametricOption = lib.mkOption { type = parametricType; };
+      parametricUncallOption = lib.mkOption { type = parametricUncall; };
+      extendedParametricOption = lib.mkOption { type = extendedParametricType; };
+      extendedParametricUncallOption = lib.mkOption { type = extendedParametricUncall; };
+      simpleUncallOption = lib.mkOption { type = simpleUncall; };
+      descriptionBasedUncallOption = lib.mkOption { type = descriptionBasedUncall; };
+      extendedSimpleOption = lib.mkOption { type = extendedSimpleType; };
+      extendedDescriptionOption = lib.mkOption { type = extendedDescriptionType; };
+    };
+}
