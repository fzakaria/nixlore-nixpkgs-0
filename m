From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/modules: Fix suggestions in submodules
Date: Fri, 12 Sep 2025 03:35:48 +0000
Message-ID: <442263.patch.143ca6688bd0@nixpkgs.nixlore.dev>
In-Reply-To: <442263@nixpkgs.nixlore.dev>
References: <442263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442263/commits/143ca6688bd0027d2d2035afad802164de52548d
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                               |  6 ++-
 lib/tests/modules.sh                          |  2 +
 .../modules/error-typo-deeply-nested.nix      | 42 +++++++++++++++++++
 lib/tests/modules/error-typo-submodule.nix    | 28 +++++++++++++
 4 files changed, 76 insertions(+), 2 deletions(-)
 create mode 100644 lib/tests/modules/error-typo-deeply-nested.nix
 create mode 100644 lib/tests/modules/error-typo-submodule.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index eb4afd03d03b..6ae8f90ee8f3 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -314,8 +314,10 @@ let
                     (addErrorContext "while evaluating a definition from `${firstDef.file}'" (showDefs [ firstDef ]));
 
                 prefix' = init (prefix ++ firstDef.prefix);
-                adj = attrNames (attrByPath prefix' { } options);
-                adj' = if prefix' == [ ] then remove "_module" adj else adj;
+                # In submodules, prefix is absolute, but options and most variables are relative to the submodule prefix.
+                lookupPath = init firstDef.prefix;
+                adj = attrNames (attrByPath lookupPath { } options);
+                adj' = if lookupPath == [ ] then remove "_module" adj else adj;
                 invalidOptName = last firstDef.prefix;
                 # For small option sets, check all; for large sets, only check distance ≤ 2
                 suggestions =
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index af40d521635e..fcf8420116c0 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -746,6 +746,8 @@ checkConfigError 'Did you mean .set\.enable.\?' config.set ./error-typo-nested.n
 checkConfigError 'Did you mean .set.\?' config ./error-typo-outside-with-nested.nix
 checkConfigError 'Did you mean .bar., .baz. or .foo.\?' config ./error-typo-multiple-suggestions.nix
 checkConfigError 'Did you mean .enable., .ebe. or .enabled.\?' config ./error-typo-large-attrset.nix
+checkConfigError 'Did you mean .services\.myservice\.port. or .services\.myservice\.enable.\?' config.services.myservice ./error-typo-submodule.nix
+checkConfigError 'Did you mean .services\.nginx\.virtualHosts\."example\.com"\.ssl\.certificate. or .services\.nginx\.virtualHosts\."example\.com"\.ssl\.certificateKey.\?' config.services.nginx.virtualHosts.\"example.com\" ./error-typo-deeply-nested.nix
 
 cat <<EOF
 ====== module tests ======
diff --git a/lib/tests/modules/error-typo-deeply-nested.nix b/lib/tests/modules/error-typo-deeply-nested.nix
new file mode 100644
index 000000000000..978bd088494d
--- /dev/null
+++ b/lib/tests/modules/error-typo-deeply-nested.nix
@@ -0,0 +1,42 @@
+{ lib, ... }:
+
+{
+  options.services = {
+    nginx = {
+      enable = lib.mkOption {
+        default = false;
+        type = lib.types.bool;
+      };
+      virtualHosts = lib.mkOption {
+        type = lib.types.attrsOf (
+          lib.types.submodule {
+            options = {
+              enableSSL = lib.mkOption {
+                default = false;
+                type = lib.types.bool;
+              };
+              ssl = {
+                certificate = lib.mkOption {
+                  default = "";
+                  type = lib.types.str;
+                };
+                certificateKey = lib.mkOption {
+                  default = "";
+                  type = lib.types.str;
+                };
+              };
+            };
+          }
+        );
+        default = { };
+      };
+    };
+  };
+
+  config = {
+    services.nginx.virtualHosts."example.com" = {
+      # Typo: "certficate" instead of "certificate" (nested within submodule)
+      ssl.certficate = "/path/to/cert";
+    };
+  };
+}
diff --git a/lib/tests/modules/error-typo-submodule.nix b/lib/tests/modules/error-typo-submodule.nix
new file mode 100644
index 000000000000..5a9db862e584
--- /dev/null
+++ b/lib/tests/modules/error-typo-submodule.nix
@@ -0,0 +1,28 @@
+{ lib, ... }:
+
+{
+  options.services = lib.mkOption {
+    type = lib.types.attrsOf (
+      lib.types.submodule {
+        options = {
+          enable = lib.mkOption {
+            default = false;
+            type = lib.types.bool;
+          };
+          port = lib.mkOption {
+            default = 8080;
+            type = lib.types.int;
+          };
+        };
+      }
+    );
+    default = { };
+  };
+
+  config = {
+    services.myservice = {
+      # Typo: "prot" instead of "port"
+      prot = 9000;
+    };
+  };
+}
