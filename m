From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] lib.contracts: add contracts module
Date: Mon, 16 Mar 2026 03:53:09 +0000
Message-ID: <500287.patch.c7f274552666@nixpkgs.nixlore.dev>
In-Reply-To: <500287@nixpkgs.nixlore.dev>
References: <500287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500287/commits/c7f2745526663d99b33052ba7b2d1d366e1e78bc
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/contracts/default.nix | 56 +++++++++++++++++++++++++++++++++++++++
 lib/default.nix           |  3 +++
 2 files changed, 59 insertions(+)
 create mode 100644 lib/contracts/default.nix

diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
new file mode 100644
index 000000000000..5854a098f50e
--- /dev/null
+++ b/lib/contracts/default.nix
@@ -0,0 +1,56 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption modules types;
+  inherit (types) attrsOf listOf option submodule str;
+  contractModule = mkOption {
+    type = submodule {
+      options = {
+        meta = mkOption {
+          description = ''
+            Useful information about the contract and its maintenance.
+          '';
+          type = submodule {
+            options = {
+              description = mkOption {
+                description = ''
+                  Description of the contract.
+                '';
+                type = str;
+              };
+              maintainers = mkOption {
+                description = ''
+                  Maintainers of the contract.
+                '';
+                type = listOf str;
+              };
+            };
+          };
+        };
+        input = mkOption {
+          description = ''
+            Input type of a contract.
+          '';
+          type = attrsOf option;
+          apply = modules.mkContract;
+        };
+        output = mkOption {
+          description = ''
+            Output type of a contract.
+          '';
+          type = attrsOf option;
+          apply = modules.mkContract;
+        };
+        behaviorTest = mkOption {
+          # The type should be more precise of course.
+          # There should actually be a NixOSTest type.
+          # And we can probably do something fancy with the `input` and `output` modules.
+          type = types.functionTo types.attrs;
+        };
+      };
+    };
+  };
+in
+# yields: attrsOf contractModule
+lib.mapAttrs (_: path: modules.evalOption contractModule (import path { inherit lib; })) {
+  fileSecrets = ./file-secrets.nix;
+}
diff --git a/lib/default.nix b/lib/default.nix
index 15949d1cdf36..5b942dbe1e87 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -72,6 +72,9 @@ let
       options = callLibs ./options.nix;
       types = callLibs ./types.nix;
 
+      # contracts
+      contracts = callLibs ./contracts;
+
       # constants
       licenses = callLibs ./licenses.nix;
       sourceTypes = callLibs ./source-types.nix;
