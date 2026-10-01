From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: do not attempt to show def-value in `_module.check` error
Date: Thu, 01 Oct 2026 23:36:48 +0000
Message-ID: <569232.patch.909171f72085@nixpkgs.nixlore.dev>
In-Reply-To: <569232@nixpkgs.nixlore.dev>
References: <569232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569232/commits/909171f720852395e91eb7db0d76e4a30d12d897
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These definition value thunks are likely to error, e.g. with infinite
recursion when the value forces the submodule-being-checked's final
option value.

Assisted-by: Gemini Pro
---
 lib/modules.nix                               |  6 +-----
 lib/tests/modules.sh                          | 19 +++++++++++--------
 .../submodule-check-undeclared-inf-rec.nix    | 19 +++++++++++++++++++
 .../submodule-check-undeclared-throw.nix      | 10 ++++++++++
 4 files changed, 41 insertions(+), 13 deletions(-)
 create mode 100644 lib/tests/modules/submodule-check-undeclared-inf-rec.nix
 create mode 100644 lib/tests/modules/submodule-check-undeclared-throw.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 64a86c55407f..2476b07bebea 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -310,10 +310,6 @@ let
             baseMsg =
               let
                 optText = showOption (prefix ++ firstDef.prefix);
-                defText =
-                  addErrorContext
-                    "while evaluating the error message for definitions for `${optText}', which is an option that does not exist"
-                    (addErrorContext "while evaluating a definition from `${firstDef.file}'" (showDefs [ firstDef ]));
 
                 # absInvalidOptionParent is absolute; other variables are relative to the submodule prefix
                 absInvalidOptionParent = init (prefix ++ firstDef.prefix);
@@ -348,7 +344,7 @@ let
                       )
                     } or `${showOption (absInvalidOptionParent ++ [ (last suggestions) ])}'?";
               in
-              "The option `${optText}' does not exist. Definition values:${defText}${suggestion}";
+              "The option `${optText}' does not exist. Defined in `${firstDef.file}'.${suggestion}";
           in
           if
             attrNames options == [ "_module" ]
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index a8d57dd19544..57b91c665439 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -207,7 +207,7 @@ checkConfigOutput '"ok"' config.result ./specialArgs-lib.nix
 checkConfigError 'It seems as if you.re trying to declare an option by placing it into .config. rather than .options.' config.wrong1 ./error-mkOption-in-config.nix
 # We currently throw this error already in `config`, but throwing in `config.nest.wrong2` would be acceptable.
 checkConfigError 'It seems as if you.re trying to declare an option by placing it into .config. rather than .options.' config.nest.wrong2 ./error-mkOption-in-config.nix
-checkConfigError 'The option .sub.wrong2. does not exist. Definition values:' config.sub ./error-mkOption-in-submodule-config.nix
+checkConfigError 'The option .sub.wrong2. does not exist. Defined in .*error-mkOption-in-submodule-config.nix.' config.sub ./error-mkOption-in-submodule-config.nix
 checkConfigError '.*This can happen if you e.g. declared your options in .types.submodule.' config.sub ./error-mkOption-in-submodule-config.nix
 checkConfigError '.*A definition for option .bad. is not of type .non-empty .list of .submodule...\.' config.bad ./error-nonEmptyListOf-submodule.nix
 
@@ -274,10 +274,9 @@ checkConfigError 'A definition for option .* is not of type .VAL value.. .*' con
 
 # Check boolean option.
 checkConfigOutput '^false$' config.enable ./declare-enable.nix
-checkConfigError 'The option .* does not exist. Definition values:\n\s*- In .*: true' config.enable ./define-enable.nix
-checkConfigError 'The option .* does not exist. Definition values:\n\s*- In .*' config.enable ./define-enable-throw.nix
-checkConfigError 'while evaluating a definition from `.*/define-enable-abort.nix' config.enable ./define-enable-abort.nix
-checkConfigError 'while evaluating the error message for definitions for .enable., which is an option that does not exist' config.enable ./define-enable-abort.nix
+checkConfigError 'The option .enable. does not exist. Defined in .*define-enable.nix.' config.enable ./define-enable.nix
+checkConfigError 'The option .enable. does not exist. Defined in .*define-enable-throw.nix.' config.enable ./define-enable-throw.nix
+checkConfigError 'The option .enable. does not exist. Defined in .*define-enable-abort.nix.' config.enable ./define-enable-abort.nix
 
 # Check boolByOr type.
 checkConfigOutput '^false$' config.value.falseFalse ./boolByOr.nix
@@ -365,7 +364,7 @@ set -- config.enable ./define-enable.nix ./declare-enable.nix
 checkConfigOutput '^true$' "$@"
 checkConfigOutput '^false$' "$@" ./disable-define-enable.nix
 checkConfigOutput '^false$' "$@" ./disable-define-enable-string-path.nix
-checkConfigError "The option .*enable.* does not exist. Definition values:\n\s*- In .*: true" "$@" ./disable-declare-enable.nix
+checkConfigError "The option .enable. does not exist. Defined in .*define-enable.nix." "$@" ./disable-declare-enable.nix
 checkConfigError "attribute .*enable.* in selection path .*config.enable.* not found" "$@" ./disable-define-enable.nix ./disable-declare-enable.nix
 checkConfigError "attribute .*enable.* in selection path .*config.enable.* not found" "$@" ./disable-enable-modules.nix
 
@@ -390,7 +389,7 @@ REQUIRE_INFINITE_RECURSION_HINT=1 checkConfigError 'infinite recursion encounter
 
 # Check _module.check.
 set -- config.enable ./declare-enable.nix ./define-enable.nix ./define-attrsOfSub-foo.nix
-checkConfigError 'The option .* does not exist. Definition values:\n\s*- In .*' "$@"
+checkConfigError 'The option .attrsOfSub. does not exist. Defined in .*define-attrsOfSub-foo.nix.' "$@"
 checkConfigOutput '^true$' "$@" ./define-module-check.nix
 
 # Check coerced value.
@@ -482,12 +481,16 @@ checkConfigError '.*lib/tests/modules/deferred-module-error.nix, via option defe
 # Check the file location information is propagated into submodules
 checkConfigOutput the-file.nix config.submodule.internalFiles.0 ./submoduleFiles.nix
 
+# Verify that attempting to print definitions for an undeclared option doesn't evaluate definition thunks with errors.
+checkConfigError 'The option .module.doesnt_exist. does not exist. Defined in .*submodule-check-undeclared-throw.nix.' config.module ./submodule-check-undeclared-throw.nix
+checkConfigError 'The option .module.doesnt_exist. does not exist. Defined in .*submodule-check-undeclared-inf-rec.nix.' config.module ./submodule-check-undeclared-inf-rec.nix
+
 
 # Check that disabledModules works recursively and correctly
 checkConfigOutput '^true$' config.enable ./disable-recursive/main.nix
 checkConfigOutput '^true$' config.enable ./disable-recursive/{main.nix,disable-foo.nix}
 checkConfigOutput '^true$' config.enable ./disable-recursive/{main.nix,disable-bar.nix}
-checkConfigError 'The option .* does not exist. Definition values:\n\s*- In .*: true' config.enable ./disable-recursive/{main.nix,disable-foo.nix,disable-bar.nix}
+checkConfigError 'The option .enable. does not exist. Defined in .*disable-recursive/main.nix.' config.enable ./disable-recursive/{main.nix,disable-foo.nix,disable-bar.nix}
 
 # Check that imports can depend on derivations
 checkConfigOutput '^true$' config.enable ./import-from-store.nix
diff --git a/lib/tests/modules/submodule-check-undeclared-inf-rec.nix b/lib/tests/modules/submodule-check-undeclared-inf-rec.nix
new file mode 100644
index 000000000000..d1b5c7e1632e
--- /dev/null
+++ b/lib/tests/modules/submodule-check-undeclared-inf-rec.nix
@@ -0,0 +1,19 @@
+{ lib, config, ... }:
+{
+  options.module = lib.mkOption {
+    type = lib.types.submodule [
+      {
+        options.foo = lib.mkOption {
+          type = lib.types.str;
+          default = "foo";
+        };
+      }
+    ];
+  };
+
+  # If the definition value was used in the undeclared option error,
+  # it'd result in infinite recursion, because the value itself requires
+  # `config.module`, which is where that error is thrown.
+  # https://github.com/NixOS/nixpkgs/pull/569232
+  config.module.doesnt_exist = config.module.foo;
+}
diff --git a/lib/tests/modules/submodule-check-undeclared-throw.nix b/lib/tests/modules/submodule-check-undeclared-throw.nix
new file mode 100644
index 000000000000..46e530d0b0bf
--- /dev/null
+++ b/lib/tests/modules/submodule-check-undeclared-throw.nix
@@ -0,0 +1,10 @@
+{ lib, ... }:
+
+{
+  options.module = lib.mkOption {
+    type = lib.types.submodule { };
+  };
+
+  # Ensure definition value isn't used in undeclared option errors.
+  config.module.doesnt_exist = abort "Value evaluated when it shouldn't be";
+}
