From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] make mkConsumer and mkProvider return a module
Date: Fri, 30 Jan 2026 20:04:59 +0000
Message-ID: <485453.patch.3fb7107833d5@nixpkgs.nixlore.dev>
In-Reply-To: <485453@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453/commits/3fb7107833d554c3884c449b040f245b5d0aa10b
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/contracts/default.nix                     | 26 ++++++----
 .../modules/misc/documentation/contracts.nix  | 14 ++---
 nixos/modules/services/backup/restic.nix      | 28 +++++-----
 nixos/modules/services/web-apps/nextcloud.nix |  8 +--
 nixos/modules/services/web-apps/stash.nix     | 26 +++++-----
 nixos/modules/testing/hardcoded-secret.nix    | 52 +++++++++----------
 6 files changed, 77 insertions(+), 77 deletions(-)

diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
index 9b6f51ebf70c..a765ab0c9f0d 100644
--- a/lib/contracts/default.nix
+++ b/lib/contracts/default.nix
@@ -9,10 +9,12 @@ let
     }:
     {
       mkConsumer = inputDefaults: {
-        input = mkConsumerOptions inputDefaults;
+        options = {
+          input = mkConsumerOptions inputDefaults;
 
-        output = mkProviderOptions { } // {
-          visible = "shallow";
+          output = mkProviderOptions { } // {
+            visible = "shallow";
+          };
         };
       };
 
@@ -22,15 +24,17 @@ let
           providerOptions ? { },
         }:
         {
-          input = mkConsumerOptions { } // {
-            visible = "shallow";
+          options = {
+            input = mkConsumerOptions { } // {
+              visible = "shallow";
+            };
+          }
+          // optionalAttrs (outputDefaults != { }) {
+            output = mkProviderOptions outputDefaults;
+          }
+          // optionalAttrs (providerOptions != { }) {
+            inherit providerOptions;
           };
-        }
-        // optionalAttrs (outputDefaults != { }) {
-          output = mkProviderOptions outputDefaults;
-        }
-        // optionalAttrs (providerOptions != { }) {
-          inherit providerOptions;
         };
 
       # Used for documentation
diff --git a/nixos/modules/misc/documentation/contracts.nix b/nixos/modules/misc/documentation/contracts.nix
index e3869b788ae3..35e16093d748 100644
--- a/nixos/modules/misc/documentation/contracts.nix
+++ b/nixos/modules/misc/documentation/contracts.nix
@@ -2,7 +2,7 @@
   Renders documentation for contracts.
   For inclusion into documentation.nixos.extraModules.
 */
-{ lib, pkgs, ... }:
+{ lib, ... }:
 let
   /**
     Causes a contracts docs to be rendered.
@@ -29,11 +29,11 @@ let
           ```nix
           {
             options.<consumer>.<option> = lib.mkOption {
-              type = lib.types.submodule {
-                options = lib.contracts.<contracts>.mkConsumer {
+              type = lib.types.submodule (
+                lib.contracts.<contracts>.mkConsumer {
                   // Fill out consumer option definitions
                 };
-              };
+              );
             };
           }
           ```
@@ -43,11 +43,11 @@ let
           ```nix
           {
             options.<provider>.<option> = lib.mkOption {
-              type = lib.types.submodule {
-                options = lib.contracts.<contracts>.mkProvider {
+              type = lib.types.submodule (
+                lib.contracts.<contracts>.mkProvider {
                   // Fill out provider option definitions
                 };
-              };
+              );
             };
           }
           ```
diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index eb12a5e4c609..c8aebc9de629 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -19,21 +19,19 @@ in
     type = lib.types.attrsOf (
       lib.types.submodule (
         { name, config, ... }:
-        {
-          options = lib.contracts.filebackup.mkProvider {
-            outputDefaults = {
-              backupService = "restic-backups-${name}.service";
-              restoreScript = "restic-backups-${name}-restore";
-            };
-            providerOptions = lib.mkOption {
-              # This should be more specific and use common submodule options
-              # with the options.services.restic.backups option.
-              description = ''
-                Passthrough options to the restic instance.
-              '';
-              type = lib.types.anything;
-              default = { };
-            };
+        lib.contracts.filebackup.mkProvider {
+          outputDefaults = {
+            backupService = "restic-backups-${name}.service";
+            restoreScript = "restic-backups-${name}-restore";
+          };
+          providerOptions = lib.mkOption {
+            # This should be more specific and use common submodule options
+            # with the options.services.restic.backups option.
+            description = ''
+              Passthrough options to the restic instance.
+            '';
+            type = lib.types.anything;
+            default = { };
           };
         }
       )
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index c82cf0a10468..f72fed1fae44 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1195,8 +1195,8 @@ in
 
         Is a consumer of the [filebackup](#opt-contracts.filebackup) contract.
       '';
-      type = lib.types.submodule {
-        options = lib.contracts.filebackup.mkConsumer {
+      type = lib.types.submodule (
+        lib.contracts.filebackup.mkConsumer {
           user = "nextcloud";
           sourceDirectories = [
             cfg.datadir
@@ -1207,8 +1207,8 @@ in
           excludePatterns = [
             ".rnd"
           ];
-        };
-      };
+        }
+      );
     };
   };
 
diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 157a07d25bd3..f721a55ae0de 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -126,7 +126,7 @@ let
       stash_boxes = mkOption {
         type = types.listOf stashBoxType;
         default = [ ];
-        description = ''Stash-box facilitates automated tagging of scenes and performers based on fingerprints and filenames'';
+        description = "Stash-box facilitates automated tagging of scenes and performers based on fingerprints and filenames";
         example = literalExpression ''
           {
             stash_boxes = [
@@ -419,13 +419,13 @@ in
 
       password = mkOption {
         type = types.nullOr (
-          lib.types.submodule {
-            options = lib.contracts.secrets.mkConsumer {
+          lib.types.submodule (
+            lib.contracts.secrets.mkConsumer {
               owner = cfg.user;
               group = cfg.group;
               mode = "0400";
-            };
-          }
+            }
+          )
         );
         default = null;
         example = "/path/to/password/file";
@@ -441,25 +441,25 @@ in
 
       jwtSecretKey = mkOption {
         type = types.nullOr (
-          lib.types.submodule {
-            options = lib.contracts.secrets.mkConsumer {
+          lib.types.submodule (
+            lib.contracts.secrets.mkConsumer {
               owner = cfg.user;
               group = cfg.group;
               mode = "0400";
-            };
-          }
+            }
+          )
         );
         description = "Path to file containing a secret used to sign JWT tokens.";
       };
       sessionStoreKey = mkOption {
         type = types.nullOr (
-          lib.types.submodule {
-            options = lib.contracts.secrets.mkConsumer {
+          lib.types.submodule (
+            lib.contracts.secrets.mkConsumer {
               owner = cfg.user;
               group = cfg.group;
               mode = "0400";
-            };
-          }
+            }
+          )
         );
         description = "Path to file containing a secret for session store.";
       };
diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index 6ce4acd099e8..3ccc39f032c7 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -37,41 +37,39 @@ in
     type = attrsOf (
       submodule (
         { name, ... }:
-        {
-          options = lib.contracts.secrets.mkProvider {
-            providerOptions = mkOption {
-              description = ''
-                Settings specific to the hardcoded secrets module.
+        lib.contracts.secrets.mkProvider {
+          providerOptions = mkOption {
+            description = ''
+              Settings specific to the hardcoded secrets module.
 
-                Define either `content` or `source`.
-              '';
+              Define either `content` or `source`.
+            '';
 
-              type = submodule {
-                options = {
-                  content = mkOption {
-                    type = nullOr str;
-                    description = ''
-                      Content of the secret as a string.
+            type = submodule {
+              options = {
+                content = mkOption {
+                  type = nullOr str;
+                  description = ''
+                    Content of the secret as a string.
 
-                      This will be stored in the nix store and should only be used for testing or maybe in dev.
-                    '';
-                    default = null;
-                  };
+                    This will be stored in the nix store and should only be used for testing or maybe in dev.
+                  '';
+                  default = null;
+                };
 
-                  source = mkOption {
-                    type = nullOr str;
-                    description = ''
-                      Source of the content of the secret as a path in the nix store.
-                    '';
-                    default = null;
-                  };
+                source = mkOption {
+                  type = nullOr str;
+                  description = ''
+                    Source of the content of the secret as a path in the nix store.
+                  '';
+                  default = null;
                 };
               };
             };
+          };
 
-            outputDefaults = {
-              path = "/run/hardcodedsecrets/hardcodedsecret_${name}";
-            };
+          outputDefaults = {
+            path = "/run/hardcodedsecrets/hardcodedsecret_${name}";
           };
         }
       )
