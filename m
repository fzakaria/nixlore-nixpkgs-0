From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] contracts: add documentation
Date: Fri, 30 Jan 2026 20:04:57 +0000
Message-ID: <485453.patch.3e6a375d41e9@nixpkgs.nixlore.dev>
In-Reply-To: <485453@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453/commits/3e6a375d41e930c169bff3759449446ac4312085
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/contracts/default.nix                     | 16 +++-
 .../modules/misc/documentation/contracts.nix  | 82 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 3 files changed, 96 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/misc/documentation/contracts.nix

diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
index 25f2ea8e5ec2..9b6f51ebf70c 100644
--- a/lib/contracts/default.nix
+++ b/lib/contracts/default.nix
@@ -11,7 +11,9 @@ let
       mkConsumer = inputDefaults: {
         input = mkConsumerOptions inputDefaults;
 
-        output = mkProviderOptions { };
+        output = mkProviderOptions { } // {
+          visible = "shallow";
+        };
       };
 
       mkProvider =
@@ -20,7 +22,9 @@ let
           providerOptions ? { },
         }:
         {
-          input = mkConsumerOptions { };
+          input = mkConsumerOptions { } // {
+            visible = "shallow";
+          };
         }
         // optionalAttrs (outputDefaults != { }) {
           output = mkProviderOptions outputDefaults;
@@ -28,6 +32,12 @@ let
         // optionalAttrs (providerOptions != { }) {
           inherit providerOptions;
         };
+
+      # Used for documentation
+      allOptions = {
+        input = mkConsumerOptions { };
+        output = mkProviderOptions { };
+      };
     };
 
   importContract =
@@ -39,7 +49,7 @@ let
       inherit (importedModule) mkConsumerOptions mkProviderOptions;
     }
     // {
-      inherit (importedModule) behaviorTest;
+      inherit (importedModule) description behaviorTest;
     };
 in
 {
diff --git a/nixos/modules/misc/documentation/contracts.nix b/nixos/modules/misc/documentation/contracts.nix
new file mode 100644
index 000000000000..e3869b788ae3
--- /dev/null
+++ b/nixos/modules/misc/documentation/contracts.nix
@@ -0,0 +1,82 @@
+/**
+  Renders documentation for contracts.
+  For inclusion into documentation.nixos.extraModules.
+*/
+{ lib, pkgs, ... }:
+let
+  /**
+    Causes a contracts docs to be rendered.
+    This is an intermediate solution until we have "native" contracts docs in some nicer form.
+  */
+  fakeSubmodule =
+    module:
+    lib.mkOption {
+      type = lib.types.submodule {
+        options = module.allOptions;
+      };
+      inherit (module) description;
+    };
+
+  contractsModule = {
+    _file = "${__curPos.file}:${toString __curPos.line}";
+    options = {
+      contracts = lib.mkOption {
+        description = ''
+          All [contracts](https://nixos.org/manual/nixos/unstable/#contracts) are found here.
+
+          Create a consumer for a contract `<contract>` with:
+
+          ```nix
+          {
+            options.<consumer>.<option> = lib.mkOption {
+              type = lib.types.submodule {
+                options = lib.contracts.<contracts>.mkConsumer {
+                  // Fill out consumer option definitions
+                };
+              };
+            };
+          }
+          ```
+
+          Create a provider for a contract `<contract>` with:
+
+          ```nix
+          {
+            options.<provider>.<option> = lib.mkOption {
+              type = lib.types.submodule {
+                options = lib.contracts.<contracts>.mkProvider {
+                  // Fill out provider option definitions
+                };
+              };
+            };
+          }
+          ```
+
+          Associate a consumer and a provider:
+
+          ```nix
+          {
+            <provider>.<option>.input = <consumer>.<option>.input;
+            <consumer>.<option>.output = <provider>.<option>.output;
+
+            // Some provider require specific options too:
+            <provider>.<option>.providerOptions = {
+              // Fill out provider specific options.
+            };
+          }
+          ```
+        '';
+        type = lib.types.submodule {
+          options = {
+            filebackup = fakeSubmodule lib.contracts.filebackup;
+          };
+        };
+      };
+    };
+  };
+in
+{
+  documentation.nixos.extraModules = [
+    contractsModule
+  ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b81c5ed28956..6291fc5d7866 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -143,6 +143,7 @@
   ./misc/assertions.nix
   ./misc/crashdump.nix
   ./misc/documentation.nix
+  ./misc/documentation/contracts.nix
   ./misc/documentation/modular-services.nix
   ./misc/extra-arguments.nix
   ./misc/ids.nix
