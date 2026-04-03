From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/30] nixos/testing/hardcoded-secret: move secrets under `fileSecrets`
Date: Fri, 03 Apr 2026 16:53:35 +0000
Message-ID: <506343.patch.35e43a9287a0@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/35e43a9287a0cea5ea4862f2c584a6d39d4f2b6a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, each attribute of `testing.hardcoded-secret` was a secret. Thus
the provider could not have options that apply to all of its secrets.

Now the secrets are in `testing.hardcoded-secret.fileSecrets.<name>`. The
new option `testing.hardcoded-secret.directory` sets the directory of
the secret files. Its default is `/run/hardcodedsecrets`, which is the
same directory as before.

Also correct the example: it set `request.user`, which is not an option
of the request. The example now sets `owner` and `group`.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_01C1cyFmsXJdW4oEaqPAdXBz
---
 nixos/modules/testing/hardcoded-secret.nix    | 112 ++++++++++--------
 .../filesecrets/hardcoded-secret.nix          |   3 +-
 nixos/tests/stash.nix                         |  14 ++-
 3 files changed, 74 insertions(+), 55 deletions(-)

diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index d498c3e8a486..0318b4f86101 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -16,63 +16,79 @@ let
   inherit (pkgs) writeText;
 in
 {
-  options.testing.hardcoded-secret = mkOption {
-    default = { };
-    description = ''
-      Hardcoded file secrets. These should only be used in tests.
+  options.testing.hardcoded-secret = {
+    directory = mkOption {
+      type = str;
+      default = "/run/hardcodedsecrets";
+      description = ''
+        Directory in which the provider writes the secret files.
+        Each secret file has the name of its entry in
+        [](#opt-testing.hardcoded-secret.fileSecrets).
+      '';
+    };
 
-      They aim to replace the usage of pkgs.writeText in NixOS VM tests
-      as those make the file world readable
-      while this module set runtime permissions on the file.
-      This makes the tests more accurate, ensuring the permissions
-      set by the contract consumer are correct.
-    '';
-    example = lib.literalExpression ''
-      {
-        mySecret = {
-          request = {
-            user = "me";
-            mode = "0400";
-          };
-          content = "My Secret";
-        };
-      }
-    '';
-    type = attrsOf (
-      submodule (
-        { name, ... }:
+    fileSecrets = mkOption {
+      default = { };
+      description = ''
+        Hardcoded file secrets. These should only be used in tests.
+
+        They aim to replace the usage of pkgs.writeText in NixOS VM tests
+        as those make the file world readable
+        while this module set runtime permissions on the file.
+        This makes the tests more accurate, ensuring the permissions
+        set by the contract consumer are correct.
+      '';
+      example = lib.literalExpression ''
         {
-          imports = [ lib.contracts.fileSecrets.interface ];
+          mySecret = {
+            request = {
+              owner = "me";
+              group = "me";
+              mode = "0400";
+            };
+            content = "My Secret";
+          };
+        }
+      '';
+      type = attrsOf (
+        submodule (
+          { name, ... }:
+          {
+            imports = [ lib.contracts.fileSecrets.interface ];
 
-          options = {
-            request = mkOption {
-              type = submodule {
-                options = {
-                  owner = mkOption { default = "root"; };
-                  group = mkOption { default = "root"; };
+            options = {
+              request = mkOption {
+                type = submodule {
+                  options = {
+                    owner = mkOption { default = "root"; };
+                    group = mkOption { default = "root"; };
+                  };
                 };
               };
-            };
 
-            response = mkOption {
-              default = { };
-              type = submodule {
-                options.path = mkOption { default = "/run/hardcodedsecrets/${name}"; };
+              response = mkOption {
+                default = { };
+                type = submodule {
+                  options.path = mkOption {
+                    default = "${cfg.directory}/${name}";
+                    defaultText = lib.literalExpression ''"''${config.testing.hardcoded-secret.directory}/<name>"'';
+                  };
+                };
               };
-            };
 
-            content = mkOption {
-              type = str;
-              description = ''
-                Content of the secret as a string.
+              content = mkOption {
+                type = str;
+                description = ''
+                  Content of the secret as a string.
 
-                This will be stored in the nix store and should only be used for testing or maybe in dev.
-              '';
+                  This will be stored in the nix store and should only be used for testing or maybe in dev.
+                '';
+              };
             };
-          };
-        }
-      )
-    );
+          }
+        )
+      );
+    };
   };
 
   config = {
@@ -112,6 +128,6 @@ in
             ${source} "${response.path}"
         '';
       }
-    ) cfg;
+    ) cfg.fileSecrets;
   };
 }
diff --git a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
index 953147676608..8ea4778dbbc3 100644
--- a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
+++ b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
@@ -12,6 +12,7 @@ test {
   providerRoot = [
     "testing"
     "hardcoded-secret"
+    "fileSecrets"
     "mysecret"
   ];
   extraModules = [
@@ -23,7 +24,7 @@ test {
         # fails when the provider sets the owner before the user exists.
         test.owner = "secretowner";
         test.group = "secretgroup";
-        testing.hardcoded-secret.mysecret.content = config.test.content;
+        testing.hardcoded-secret.fileSecrets.mysecret.content = config.test.content;
       }
     )
   ];
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
index 7ebc517cabe7..6cebce46ae7c 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -17,10 +17,12 @@ import ./make-test-python.nix (
           enable = true;
 
           username = "test";
-          passwordFile.response = config.testing.hardcoded-secret."stash-password".response;
+          passwordFile.response = config.testing.hardcoded-secret.fileSecrets."stash-password".response;
 
-          jwtSecretKey.response.path = config.testing.hardcoded-secret."jwt_secret_key".response.path;
-          sessionStoreKey.response.path = config.testing.hardcoded-secret."session_store_key".response.path;
+          jwtSecretKey.response.path =
+            config.testing.hardcoded-secret.fileSecrets."jwt_secret_key".response.path;
+          sessionStoreKey.response.path =
+            config.testing.hardcoded-secret.fileSecrets."session_store_key".response.path;
 
           plugins =
             let
@@ -65,15 +67,15 @@ import ./make-test-python.nix (
             stash = [ { path = "/srv"; } ];
           };
         };
-        testing.hardcoded-secret."stash-password" = {
+        testing.hardcoded-secret.fileSecrets."stash-password" = {
           request = config.services.stash.passwordFile.request;
           content = "MyPassword";
         };
-        testing.hardcoded-secret."jwt_secret_key" = {
+        testing.hardcoded-secret.fileSecrets."jwt_secret_key" = {
           request = config.services.stash.jwtSecretKey.request;
           content = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
         };
-        testing.hardcoded-secret."session_store_key" = {
+        testing.hardcoded-secret.fileSecrets."session_store_key" = {
           request = config.services.stash.sessionStoreKey.request;
           content = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
         };
