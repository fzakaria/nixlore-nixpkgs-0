From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] lib.modules: add evalOption
Date: Mon, 16 Mar 2026 03:53:08 +0000
Message-ID: <500287.patch.ad23adbae9b1@nixpkgs.nixlore.dev>
In-Reply-To: <500287@nixpkgs.nixlore.dev>
References: <500287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500287/commits/ad23adbae9b107a98d8f2a002c17fca59c3b09b2
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/modules.nix                       | 27 +++++++++++++++++++++++++
 lib/tests/modules.sh                  |  1 +
 lib/tests/modules/evalOption.nix      | 29 +++++++++++++++++++++++++++
 lib/tests/modules/extendedOptions.nix | 14 +++++++++++++
 4 files changed, 71 insertions(+)
 create mode 100644 lib/tests/modules/evalOption.nix
 create mode 100644 lib/tests/modules/extendedOptions.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 1278b4b691c0..40fe7597e109 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -2077,6 +2077,32 @@ let
     config = lib.importTOML file;
   };
 
+  /**
+    Evaluate a configuration in the context of a corresponding module system option.
+
+    modules.evalOption :: option -> attrs -> attrs
+
+    # Inputs
+
+    `option`
+
+    : 1\. Module system option in which to evaluate the configuration
+
+    `conf`
+
+    : 2\. Configuration to evaluate within the option
+  */
+  evalOption =
+    option: conf:
+    (lib.evalModules {
+      modules = [
+        {
+          options.opt = option;
+          config.opt = conf;
+        }
+      ];
+    }).config.opt;
+
   /**
     Extend a (sub-)module option with a set of overrides.
 
@@ -2402,6 +2428,7 @@ private
   #       are just needed by types.nix, but are not meant to be consumed
   #       externally.
   inherit
+    evalOption
     extendOption
     extendSubmodule
     defaultOrderPriority
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index c203ca803173..22c9a7a21dd4 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -822,6 +822,7 @@ checkConfigOutput '^true$' config.viaConfig ./mkDefinition.nix
 checkConfigOutput '^true$' config.mkMerge ./mkDefinition.nix
 checkConfigOutput '^true$' config.mkForce ./mkDefinition.nix
 
+checkConfigOutput '2' config.bar.baz ./evalOption.nix
 checkConfigError 'not of type' config.foo.bar ./extendOption.nix
 checkConfigError 'not of type' config.foo.bar ./extendSubmodule.nix
 checkConfigError 'not of type' config.foo.bar ./mkContract.nix
diff --git a/lib/tests/modules/evalOption.nix b/lib/tests/modules/evalOption.nix
new file mode 100644
index 000000000000..1c043cdcf398
--- /dev/null
+++ b/lib/tests/modules/evalOption.nix
@@ -0,0 +1,29 @@
+{ lib, ... }:
+let
+  inherit (lib) modules mkOption types;
+in
+{
+  options.bar = mkOption {
+    default =
+      modules.evalOption
+        (mkOption {
+          default = { };
+          type = types.submodule (
+            { config, ... }:
+            {
+              options = {
+                foo = mkOption {
+                  type = types.int;
+                };
+                baz = mkOption {
+                  default = config.foo + 1;
+                };
+              };
+            }
+          );
+        })
+        {
+          foo = 1;
+        };
+  };
+}
diff --git a/lib/tests/modules/extendedOptions.nix b/lib/tests/modules/extendedOptions.nix
new file mode 100644
index 000000000000..fcf5a9df5837
--- /dev/null
+++ b/lib/tests/modules/extendedOptions.nix
@@ -0,0 +1,14 @@
+{ lib, ... }:
+{
+  options.foo = lib.mkOption {
+    default = { };
+    type =
+      lib.modules.extendedOptions
+        {
+          bar = lib.mkOption { type = lib.types.int; };
+        }
+        {
+          bar.default = "baz";
+        };
+  };
+}
