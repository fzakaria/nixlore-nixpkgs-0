From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] lib.modules: add extendSubmodule
Date: Mon, 16 Mar 2026 03:53:06 +0000
Message-ID: <500287.patch.d11ad3e0a9b5@nixpkgs.nixlore.dev>
In-Reply-To: <500287@nixpkgs.nixlore.dev>
References: <500287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500287/commits/d11ad3e0a9b5f4dd67c62660f8c871e7e8a7240b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/modules.nix                       | 47 +++++++++++++++++++++++++++
 lib/tests/modules.sh                  |  1 +
 lib/tests/modules/extendSubmodule.nix | 16 +++++++++
 3 files changed, 64 insertions(+)
 create mode 100644 lib/tests/modules/extendSubmodule.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index b89308208b99..98d9237bc166 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -2165,6 +2165,52 @@ let
     );
 
   /**
+    Extend a (sub-)module type with a set of overrides.
+
+    modules.extendSubmodule :: attrs -> optionType -> optionType
+
+    # Inputs
+
+    `overrides`
+
+    : 1\. A (recursive) attrset of fields to add to the option
+
+    `mod`
+
+    : 2\. A (sub-)module type to extend with `overrides`
+
+    Example:
+
+    ```nix
+    { config, lib, ... }:
+    let
+      inherit (lib) mkOption modules types;
+    in
+    {
+      options.foo = mkOption {
+        default = { };
+        type = modules.extendSubmodule
+          bar = {
+            default = 10;
+            defaultText = "10";
+          };
+          (types.submodule {
+            options.bar = mkOption {
+              type = types.int;
+            };
+          });
+      };
+    }
+    ```
+  */
+  extendSubmodule =
+    overrides: mod:
+    (extendOption overrides (
+      lib.mkOption {
+        type = mod;
+      }
+    )).type;
+
   private =
     mapAttrs
       (
@@ -2315,6 +2361,7 @@ private
   #       externally.
   inherit
     extendOption
+    extendSubmodule
     defaultOrderPriority
     defaultOverridePriority
     doRename
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 6c90451aee5d..52b093d9707d 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -824,6 +824,7 @@ checkConfigOutput '^true$' config.mkForce ./mkDefinition.nix
 
 # extend*
 checkConfigError 'not of type' config.foo.bar ./extendOption.nix
+checkConfigError 'not of type' config.foo.bar ./extendSubmodule.nix
 
 # specialArgs._class
 checkConfigOutput '"nixos"' config.nixos.config.foo ./specialArgs-class.nix
diff --git a/lib/tests/modules/extendSubmodule.nix b/lib/tests/modules/extendSubmodule.nix
new file mode 100644
index 000000000000..50f99bf77829
--- /dev/null
+++ b/lib/tests/modules/extendSubmodule.nix
@@ -0,0 +1,16 @@
+{ lib, ... }:
+{
+  options.foo = lib.mkOption {
+    default = { };
+    type =
+      lib.modules.extendSubmodule
+        {
+          bar.default = "baz";
+        }
+        (
+          lib.types.submodule {
+            options.bar = lib.mkOption { type = lib.types.int; };
+          }
+        );
+  };
+}
