From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types.submoduleWith: add cancel parameter
Date: Wed, 09 Sep 2026 08:47:21 +0000
Message-ID: <561534.patch.edc81abda662@nixpkgs.nixlore.dev>
In-Reply-To: <561534@nixpkgs.nixlore.dev>
References: <561534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561534/commits/edc81abda662f6df485ac759772936dd1b854241
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make self-referential (fixpoint) definitions and `mkIf false` work
simultaneously, if the module author chooses to support this.
---
 lib/tests/modules.sh                          |  3 +
 lib/tests/modules/submoduleWith-cancel.nix    | 89 +++++++++++++++++++
 lib/types.nix                                 | 23 ++++-
 .../development/option-types.section.md       | 29 +++++-
 4 files changed, 142 insertions(+), 2 deletions(-)
 create mode 100644 lib/tests/modules/submoduleWith-cancel.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 94aeea299e04..4512fc1b2961 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -349,6 +349,9 @@ checkConfigOutput '^true$' "$@" ./define-enable.nix ./define-attrsOfSub-if-foo-e
 checkConfigOutput '^true$' "$@" ./define-enable.nix ./define-attrsOfSub-foo-if-enable.nix
 checkConfigOutput '^true$' "$@" ./define-enable.nix ./define-attrsOfSub-foo-enable-if.nix
 
+# Check wholly mkIf-disabled submodule in lazyAttrsOf.
+checkConfigOutput '^"ok"$' config.result ./submoduleWith-cancel.nix
+
 # Check importApply
 checkConfigOutput '"abc"' config.value ./importApply.nix
 # importApply does not set a key.
diff --git a/lib/tests/modules/submoduleWith-cancel.nix b/lib/tests/modules/submoduleWith-cancel.nix
new file mode 100644
index 000000000000..c9780ccf002c
--- /dev/null
+++ b/lib/tests/modules/submoduleWith-cancel.nix
@@ -0,0 +1,89 @@
+{ config, lib, ... }:
+let
+  inherit (lib) types mkOption;
+  inherit (types)
+    attrsOf
+    lazyAttrsOf
+    submoduleWith
+    listOf
+    int
+    ;
+
+  widget = { ... }: {
+    options.enable = mkOption { default = true; };
+    options.extra = mkOption {
+      type = listOf int;
+      description = "just evidence for type merging";
+    };
+  };
+in
+{
+  imports = [
+    {
+      options.typeMerged = mkOption {
+        type = lazyAttrsOf (submoduleWith {
+          modules = [ ];
+          cancel = {
+            enable = false;
+            extra = [ 2 ];
+          };
+        });
+      };
+    }
+  ];
+  options = {
+    widgets = mkOption {
+      type = lazyAttrsOf (submoduleWith {
+        modules = [ widget ];
+        cancel = {
+          enable = false;
+        };
+      });
+    };
+    typeMerged = mkOption {
+      type = lazyAttrsOf (submoduleWith {
+        modules = [ widget ];
+        cancel = {
+          enable = false;
+          extra = [ 1 ];
+        };
+      });
+    };
+    unmitigated = mkOption {
+      type = lazyAttrsOf (submoduleWith {
+        modules = [ widget ];
+      });
+    };
+    unused = mkOption {
+      type = attrsOf (submoduleWith {
+        modules = [ widget ];
+        cancel = abort "must not use";
+      });
+    };
+    result = mkOption { };
+  };
+  config = {
+    widgets.default = { };
+    widgets.disabled = {
+      enable = false;
+    };
+    widgets.self-referential.enable = config.widgets.default.enable;
+    widgets.cancelled = lib.mkIf false (abort "must not use");
+    unmitigated.cancelled = lib.mkIf false (abort "must not use");
+    unused.disappeared = lib.mkIf false (abort "must not use");
+    typeMerged.it = lib.mkIf false (abort "must not use");
+    result =
+      assert config.widgets.default.enable;
+      assert !config.widgets.disabled.enable;
+      assert !config.widgets.cancelled.enable; # the main assertion
+      assert config.widgets.self-referential.enable;
+      assert config.unmitigated.cancelled.enable; # could warn/deprecate/error later
+      assert config.unused == { };
+      assert
+        config.typeMerged.it.extra == [
+          1
+          2
+        ];
+      "ok";
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 32a56dc98e38..47d29713b471 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1395,6 +1395,7 @@ rec {
       shorthandOnlyDefinesConfig ? false,
       description ? null,
       class ? null,
+      cancel ? { },
     }@attrs:
     let
       inherit (lib.modules) evalModules;
@@ -1486,7 +1487,12 @@ rec {
           };
       };
       emptyValue = {
-        value = base.config;
+        value =
+          if cancel == { } then
+            # avoid small extendModules detour
+            base.config
+          else
+            (base.extendModules { modules = [ cancel ]; }).config;
       };
       getSubOptions =
         prefix:
@@ -1529,6 +1535,7 @@ rec {
             specialArgs
             shorthandOnlyDefinesConfig
             description
+            cancel
             ;
         };
         binOp = lhs: rhs: {
@@ -1570,6 +1577,20 @@ rec {
               lhs.description
             else
               throw "A submoduleWith option is declared multiple times with conflicting descriptions";
+          cancel =
+            # avoid constructing a module if possible
+            if lhs.cancel == { } then
+              rhs.cancel
+            else if rhs.cancel == { } then
+              lhs.cancel
+            else
+              # combine the modules
+              {
+                imports = [
+                  lhs.cancel
+                  rhs.cancel
+                ];
+              };
         };
       };
     };
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 720f5823d068..3e96ec737885 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -282,7 +282,7 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
     options. This is equivalent to
     `types.submoduleWith { modules = toList o; shorthandOnlyDefinesConfig = true; }`.
 
-`types.submoduleWith` { *`modules`*, *`specialArgs`* ? {}, *`shorthandOnlyDefinesConfig`* ? false }
+`types.submoduleWith` { *`modules`*, *`specialArgs`* ? {}, *`shorthandOnlyDefinesConfig`* ? false, *`cancel`* ? { } }
 
 :   Like `types.submodule`, but more flexible and with better defaults.
     It has parameters
@@ -322,6 +322,26 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
         requires using a function:
         `the-submodule = { ... }: { options = { ... }; }`.
 
+    -   *`cancel`* A module that disables the submodule in a user-defined way.
+
+        This module is added to `modules` when the submodule has no definitions.
+
+        The motivating use case is *lazily typed attrset*, such as one produced by [`lazyAttrsOf`].
+        However, it is also used when a "bare" submodule does not have a default, e.g. `options.foo = mkOption { type = submoduleWith ...; };`.
+
+        Since a lazily typed attribute set can not make an attribute disappear
+        when the only definition is `mkIf false <...>`, you may use the `cancel`
+        parameter to provide a way to compensate for this lack of filtering.
+
+        When the submodule is asked to return a value for such a completely
+        definitionless evaluation, it will evaluate the `cancel` module instead.
+
+        A common definition is `{ enable = false; }`, but any valid module can
+        be provided here.
+
+        When all consumers of the lazy attribute set correctly [filter](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.attrsets.filterAttrs) out
+        the cancelled modules, both self-referential and `mkIf false` definitions work correctly.
+
 `types.deferredModule`
 
 :   Whereas `submodule` represents an option tree, `deferredModule` represents
@@ -470,6 +490,11 @@ Composed types are types that take a type as parameter. `listOf
     returned instead for the same `mkIf false` definition.
     :::
 
+    ::: {.warning}
+    When evaluating a `mkIf false <...>` attribute definition in `lazyAttrsOf (submoduleWith a)`,
+    neither `a.cancel` nor `a.modules` modules have access to a valid `name` module argument.
+    :::
+
 `types.attrsWith` { *`elemType`*, *`lazy`* ? false, *`placeholder`* ? "name" }
 
 :   An attribute set of where all the values are of *`elemType`* type.
@@ -864,3 +889,5 @@ The only required parameter is `name`.
     :   A binary operation that can merge the payloads of two same
         types. Defined as a function that take two payloads as
         parameters and return the payloads merged.
+
+[`lazyAttrsOf`]: #sec-option-types-composed
