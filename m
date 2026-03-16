From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] lib.modules: add extendOption
Date: Mon, 16 Mar 2026 03:53:05 +0000
Message-ID: <500287.patch.8c596e208bf6@nixpkgs.nixlore.dev>
In-Reply-To: <500287@nixpkgs.nixlore.dev>
References: <500287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500287/commits/8c596e208bf621504feaa678a14ebc0d99f485eb
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/modules.nix                    | 89 ++++++++++++++++++++++++++++++
 lib/tests/modules.sh               |  3 +
 lib/tests/modules/extendOption.nix | 16 ++++++
 3 files changed, 108 insertions(+)
 create mode 100644 lib/tests/modules/extendOption.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 6d430effcc89..b89308208b99 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -2077,6 +2077,94 @@ let
     config = lib.importTOML file;
   };
 
+  /**
+    Extend a (sub-)module option with a set of overrides.
+
+    modules.extendOption :: attrs -> option -> option
+
+    # Inputs
+
+    `overrides`
+
+    : 1\. A (recursive) attrset of fields to add to the option
+
+    `opt`
+
+    : 2\. Option to extend with `overrides`
+
+    Example:
+
+    ```nix
+    { config, lib, ... }:
+    let
+      inherit (lib) mkOption modules types;
+    in
+    {
+      options.foo = modules.extendOption
+        {
+          bar = {
+            default = 10;
+            defaultText = "10";
+          };
+        }
+        (mkOption {
+          type = types.submodule {
+            options.bar = mkOption {
+              type = types.int;
+            };
+          };
+        })
+    }
+    ```
+  */
+  extendOption =
+    overrides: opt:
+    let
+      inherit (opt) type;
+      isSubmodule = lib.isOptionType type && type.name == "submodule";
+      # (deduplicated) keys from submodules to iterate over
+      # we don't need the values, but attrset offers O(1) containment checks
+      subOptions = lib.optionalAttrs isSubmodule (
+        lib.attrsets.mergeAttrsList (lib.lists.map (mod: mod.options or { }) type.getSubModules)
+      );
+      subOverrides = lib.filterAttrs (k: _: subOptions ? ${k}) overrides;
+      directOverrides = lib.filterAttrs (k: _: !(subOptions ? ${k})) overrides;
+    in
+    lib.mkOption (
+      # re-wrap existing option attributes
+      (builtins.removeAttrs opt [ "_type" ])
+      # if we are annotating something that isn't a sub-module,
+      # just override relevant attributes on the option
+      // directOverrides
+      # to annotate a sub-module, presume we should just annotate its sub-options,
+      # which we iterate over to reconstruct with relevant annotations.
+      // lib.optionalAttrs isSubmodule {
+        type = lib.types.submoduleWith (
+          # meta we will not change
+          type.functor.payload
+          # modules are the parameter that will change as per our overrides
+          // {
+            modules = [
+              {
+                options = lib.mapAttrs (
+                  k: _:
+                  let
+                    # option for the attribute in question: for now presume just one sub-module had it
+                    attrOpt = (lib.head (lib.filter (m: (m.options or { }) ? ${k}) type.getSubModules)).options.${k};
+                    # any overrides for the attribute in question
+                    attrOverrides = subOverrides.${k} or { };
+                  in
+                  # recurse until we have no more overrides to annotate the option with
+                  if attrOverrides != { } then extendOption attrOverrides attrOpt else attrOpt
+                ) subOptions;
+              }
+            ];
+          }
+        );
+      }
+    );
+
+  /**
   private =
     mapAttrs
       (
@@ -2226,6 +2314,7 @@ private
   #       are just needed by types.nix, but are not meant to be consumed
   #       externally.
   inherit
+    extendOption
     defaultOrderPriority
     defaultOverridePriority
     doRename
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 6d662ca13b76..6c90451aee5d 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -822,6 +822,9 @@ checkConfigOutput '^true$' config.viaConfig ./mkDefinition.nix
 checkConfigOutput '^true$' config.mkMerge ./mkDefinition.nix
 checkConfigOutput '^true$' config.mkForce ./mkDefinition.nix
 
+# extend*
+checkConfigError 'not of type' config.foo.bar ./extendOption.nix
+
 # specialArgs._class
 checkConfigOutput '"nixos"' config.nixos.config.foo ./specialArgs-class.nix
 checkConfigOutput '"bar"' config.conditionalImportAsNixos.config.foo ./specialArgs-class.nix
diff --git a/lib/tests/modules/extendOption.nix b/lib/tests/modules/extendOption.nix
new file mode 100644
index 000000000000..a03fe728e299
--- /dev/null
+++ b/lib/tests/modules/extendOption.nix
@@ -0,0 +1,16 @@
+{ lib, ... }:
+{
+  options.foo =
+    lib.modules.extendOption
+      {
+        bar.default = "baz";
+      }
+      (
+        lib.mkOption {
+          default = { };
+          type = lib.types.submodule {
+            options.bar = lib.mkOption { type = lib.types.int; };
+          };
+        }
+      );
+}
