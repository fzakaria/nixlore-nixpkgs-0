From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Thu, 28 Aug 2025 17:14:15 +0000
Message-ID: <437972.patch.dd3223524116@nixpkgs.nixlore.dev>
In-Reply-To: <437972@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972/commits/dd322352411651a113866e92809878c37d81f18a
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  5 +++
 ...eclare-submoduleWith-onlydefinesconfig.nix | 21 ++++++++++++
 ...moduleWith-onlydefinesconfig-path-file.nix |  4 +++
 ...e-submoduleWith-onlydefinesconfig-path.nix |  3 ++
 ...define-submoduleWith-onlydefinesconfig.nix |  7 ++++
 lib/types.nix                                 | 33 +++++++++++++++----
 .../development/option-types.section.md       |  8 ++++-
 7 files changed, 73 insertions(+), 8 deletions(-)
 create mode 100644 lib/tests/modules/declare-submoduleWith-onlydefinesconfig.nix
 create mode 100644 lib/tests/modules/define-submoduleWith-onlydefinesconfig-path-file.nix
 create mode 100644 lib/tests/modules/define-submoduleWith-onlydefinesconfig-path.nix
 create mode 100644 lib/tests/modules/define-submoduleWith-onlydefinesconfig.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index aa3be1ef7599..8a0954c82375 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -394,6 +394,11 @@ checkConfigOutput '^"pkgs\.\\"123\\"\.\\"with\\\\\\"quote\\"\.hello"$' options.p
 ## specialArgs should work
 checkConfigOutput '^"foo"$' config.submodule.foo ./declare-submoduleWith-special.nix
 
+## onlyDefinesConfig behaves as expected
+checkConfigOutput '^true$' config.submodule.config ./declare-submoduleWith-onlydefinesconfig.nix ./define-submoduleWith-onlydefinesconfig.nix
+checkConfigOutput '^true$' config.submodule.config ./declare-submoduleWith-onlydefinesconfig.nix ./define-submoduleWith-onlydefinesconfig-path.nix
+checkConfigError 'is not of type `boolean' config.submodule.config ./declare-submoduleWith-onlydefinesconfig.nix ./define-submoduleWith-noshorthand.nix
+
 ## shorthandOnlyDefinesConfig behaves as expected
 checkConfigOutput '^true$' config.submodule.config ./declare-submoduleWith-shorthand.nix ./define-submoduleWith-shorthand.nix
 checkConfigError 'is not of type `boolean' config.submodule.config ./declare-submoduleWith-shorthand.nix ./define-submoduleWith-noshorthand.nix
diff --git a/lib/tests/modules/declare-submoduleWith-onlydefinesconfig.nix b/lib/tests/modules/declare-submoduleWith-onlydefinesconfig.nix
new file mode 100644
index 000000000000..2101d1c8237f
--- /dev/null
+++ b/lib/tests/modules/declare-submoduleWith-onlydefinesconfig.nix
@@ -0,0 +1,21 @@
+{ lib, ... }:
+let
+  sub = {
+    # An option named `config`; reason to have `onlyDefinesConfig = true;`
+    options.config = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+    };
+    config._module.args.bar = true;
+  };
+in
+{
+  options.submodule = lib.mkOption {
+    type = lib.types.submoduleWith {
+      modules = [ sub ];
+      specialArgs.foo = true;
+      onlyDefinesConfig = true;
+    };
+    default = { };
+  };
+}
diff --git a/lib/tests/modules/define-submoduleWith-onlydefinesconfig-path-file.nix b/lib/tests/modules/define-submoduleWith-onlydefinesconfig-path-file.nix
new file mode 100644
index 000000000000..abf58534ecd1
--- /dev/null
+++ b/lib/tests/modules/define-submoduleWith-onlydefinesconfig-path-file.nix
@@ -0,0 +1,4 @@
+{ foo, bar, ... }:
+{
+  config = foo && bar;
+}
diff --git a/lib/tests/modules/define-submoduleWith-onlydefinesconfig-path.nix b/lib/tests/modules/define-submoduleWith-onlydefinesconfig-path.nix
new file mode 100644
index 000000000000..5fac10cf444a
--- /dev/null
+++ b/lib/tests/modules/define-submoduleWith-onlydefinesconfig-path.nix
@@ -0,0 +1,3 @@
+{
+  submodule = ./define-submoduleWith-onlydefinesconfig-path-file.nix;
+}
diff --git a/lib/tests/modules/define-submoduleWith-onlydefinesconfig.nix b/lib/tests/modules/define-submoduleWith-onlydefinesconfig.nix
new file mode 100644
index 000000000000..795834be31d7
--- /dev/null
+++ b/lib/tests/modules/define-submoduleWith-onlydefinesconfig.nix
@@ -0,0 +1,7 @@
+{
+  submodule =
+    { foo, bar, ... }:
+    {
+      config = foo && bar;
+    };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 6b51f9254a00..cb16cf2db518 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1184,6 +1184,7 @@ let
         {
           modules,
           specialArgs ? { },
+          onlyDefinesConfig ? false,
           shorthandOnlyDefinesConfig ? false,
           description ? null,
           class ? null,
@@ -1195,11 +1196,21 @@ let
             defs:
             map (
               { value, file }:
-              if isAttrs value && shorthandOnlyDefinesConfig then
+              if isAttrs value && (onlyDefinesConfig || shorthandOnlyDefinesConfig) then
                 {
                   _file = file;
                   config = value;
                 }
+              else if isFunction value && onlyDefinesConfig then
+                lib.setFunctionArgs (args: {
+                  _file = file;
+                  config = value args;
+                }) (lib.functionArgs value)
+              else if builtins.isPath value && onlyDefinesConfig then
+                lib.setFunctionArgs (args: {
+                  _file = file;
+                  config = import value args;
+                }) (lib.functionArgs (import value))
               else
                 {
                   _file = file;
@@ -1273,12 +1284,10 @@ let
           getSubOptions =
             prefix:
             let
-              docsEval = (
-                base.extendModules {
-                  inherit prefix;
-                  modules = [ noCheckForDocsModule ];
-                }
-              );
+              docsEval = base.extendModules {
+                inherit prefix;
+                modules = [ noCheckForDocsModule ];
+              };
               # Intentionally shadow the freeformType from the possibly *checked*
               # configuration. See `noCheckForDocsModule` comment.
               inherit (docsEval._module) freeformType;
@@ -1309,6 +1318,7 @@ let
                 modules
                 class
                 specialArgs
+                onlyDefinesConfig
                 shorthandOnlyDefinesConfig
                 description
                 ;
@@ -1334,6 +1344,15 @@ let
                   lhs.specialArgs // rhs.specialArgs
                 else
                   throw "A submoduleWith option is declared multiple times with the same specialArgs \"${toString (attrNames intersecting)}\"";
+              onlyDefinesConfig =
+                if lhs.onlyDefinesConfig == null then
+                  rhs.onlyDefinesConfig
+                else if rhs.onlyDefinesConfig == null then
+                  lhs.onlyDefinesConfig
+                else if lhs.onlyDefinesConfig == rhs.onlyDefinesConfig then
+                  lhs.onlyDefinesConfig
+                else
+                  throw "A submoduleWith option is declared multiple times with conflicting onlyDefinesConfig values";
               shorthandOnlyDefinesConfig =
                 if lhs.shorthandOnlyDefinesConfig == null then
                   rhs.shorthandOnlyDefinesConfig
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 96ea8ae79f55..8f494e9e93e6 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -251,7 +251,7 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
     options. This is equivalent to
     `types.submoduleWith { modules = toList o; shorthandOnlyDefinesConfig = true; }`.
 
-`types.submoduleWith` { *`modules`*, *`specialArgs`* ? {}, *`shorthandOnlyDefinesConfig`* ? false }
+`types.submoduleWith` { *`modules`*, *`specialArgs`* ? {}, *`onlyDefinesConfig`* ? false, *`shorthandOnlyDefinesConfig`* ? false }
 
 :   Like `types.submodule`, but more flexible and with better defaults.
     It has parameters
@@ -274,6 +274,12 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
         because `lib` itself is used to define `_module.args`, which
         makes using `_module.args` to define it impossible.
 
+    -   *`onlyDefinesConfig`* Whether definitions of this type should
+        always default to the `config` section of a module. In contrast to
+        `shorthandOnlyDefinesConfig`, this applies to all definition values,
+        including functions and paths. When a value is a function, it is invoked
+        with the same arguments as the module itself.
+
     -   *`shorthandOnlyDefinesConfig`* Whether definitions of this type
         should default to the `config` section of a module (see
         [Example: Structure of NixOS Modules](#ex-module-syntax))
