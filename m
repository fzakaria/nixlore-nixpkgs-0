From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] lib.modules: add mkContract
Date: Mon, 16 Mar 2026 03:53:07 +0000
Message-ID: <500287.patch.5a2b91e4fe11@nixpkgs.nixlore.dev>
In-Reply-To: <500287@nixpkgs.nixlore.dev>
References: <500287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500287/commits/5a2b91e4fe114803ec4e51e5d9573961f6911692
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/modules.nix                  | 43 ++++++++++++++++++++++++++++++++
 lib/tests/modules.sh             |  2 +-
 lib/tests/modules/mkContract.nix | 14 +++++++++++
 3 files changed, 58 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/mkContract.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 98d9237bc166..1278b4b691c0 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -2211,6 +2211,48 @@ let
       }
     )).type;
 
+  /**
+    Construct a (sub-)module type from options and a set of overrides.
+
+    modules.mkContract :: attrsOf option -> attrs -> optionType
+
+    # Inputs
+
+    `options`
+
+    : 1\. An attrset of module options from which to construct the submodule type
+
+    `overrides`
+
+    : 2\. A (recursive) attrset of fields to add to the submodule type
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
+        type = modules.mkContract
+          {
+            bar = mkOption {
+              type = types.int;
+            };
+          }
+          bar = {
+            default = 10;
+            defaultText = "10";
+          };
+      };
+    }
+    ```
+  */
+  mkContract =
+    options: overrides: extendSubmodule overrides (lib.types.submodule { inherit options; });
+
   private =
     mapAttrs
       (
@@ -2387,6 +2429,7 @@ private
     mkAssert
     mkBefore
     mkChangedOptionModule
+    mkContract
     mkDefault
     mkDefinition
     mkDerivedConfig
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 52b093d9707d..c203ca803173 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -822,9 +822,9 @@ checkConfigOutput '^true$' config.viaConfig ./mkDefinition.nix
 checkConfigOutput '^true$' config.mkMerge ./mkDefinition.nix
 checkConfigOutput '^true$' config.mkForce ./mkDefinition.nix
 
-# extend*
 checkConfigError 'not of type' config.foo.bar ./extendOption.nix
 checkConfigError 'not of type' config.foo.bar ./extendSubmodule.nix
+checkConfigError 'not of type' config.foo.bar ./mkContract.nix
 
 # specialArgs._class
 checkConfigOutput '"nixos"' config.nixos.config.foo ./specialArgs-class.nix
diff --git a/lib/tests/modules/mkContract.nix b/lib/tests/modules/mkContract.nix
new file mode 100644
index 000000000000..c8abe8779a6d
--- /dev/null
+++ b/lib/tests/modules/mkContract.nix
@@ -0,0 +1,14 @@
+{ lib, ... }:
+{
+  options.foo = lib.mkOption {
+    default = { };
+    type =
+      lib.modules.mkContract
+        {
+          bar = lib.mkOption { type = lib.types.int; };
+        }
+        {
+          bar.default = "baz";
+        };
+  };
+}
