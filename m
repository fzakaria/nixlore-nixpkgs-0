From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/30] nixos/testing/hardcoded-secret: move `content` under `providerOptions`
Date: Fri, 03 Apr 2026 16:53:36 +0000
Message-ID: <506343.patch.661d365c20c7@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/661d365c20c73675b17d987e34834426d9a68587
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The options `request` and `response` come from the file secrets
contract. The option `content` is specific to this provider. Put it in
the `providerOptions` namespace, so that the options of the contract
and the options of the provider are separate.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_01C1cyFmsXJdW4oEaqPAdXBz
---
 nixos/modules/testing/hardcoded-secret.nix    | 22 ++++++++++++-------
 .../filesecrets/hardcoded-secret.nix          |  2 +-
 nixos/tests/stash.nix                         |  6 ++---
 3 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index 0318b4f86101..184e16719fdd 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -46,7 +46,7 @@ in
               group = "me";
               mode = "0400";
             };
-            content = "My Secret";
+            providerOptions.content = "My Secret";
           };
         }
       '';
@@ -76,13 +76,19 @@ in
                 };
               };
 
-              content = mkOption {
-                type = str;
-                description = ''
-                  Content of the secret as a string.
+              providerOptions = mkOption {
+                description = "Options of this provider that are not part of the file secrets contract.";
+                default = { };
+                type = submodule {
+                  options.content = mkOption {
+                    type = str;
+                    description = ''
+                      Content of the secret as a string.
 
-                  This will be stored in the nix store and should only be used for testing or maybe in dev.
-                '';
+                      This will be stored in the nix store and should only be used for testing or maybe in dev.
+                    '';
+                  };
+                };
               };
             };
           }
@@ -101,7 +107,7 @@ in
     systemd.services = mapAttrs' (
       n: cfg':
       let
-        source = writeText "hardcodedsecret_${n}_content" cfg'.content;
+        source = writeText "hardcodedsecret_${n}_content" cfg'.providerOptions.content;
 
         inherit (cfg') request response;
       in
diff --git a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
index 8ea4778dbbc3..09b83f87addf 100644
--- a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
+++ b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
@@ -24,7 +24,7 @@ test {
         # fails when the provider sets the owner before the user exists.
         test.owner = "secretowner";
         test.group = "secretgroup";
-        testing.hardcoded-secret.fileSecrets.mysecret.content = config.test.content;
+        testing.hardcoded-secret.fileSecrets.mysecret.providerOptions.content = config.test.content;
       }
     )
   ];
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
index 6cebce46ae7c..56ff6f9f047a 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -69,15 +69,15 @@ import ./make-test-python.nix (
         };
         testing.hardcoded-secret.fileSecrets."stash-password" = {
           request = config.services.stash.passwordFile.request;
-          content = "MyPassword";
+          providerOptions.content = "MyPassword";
         };
         testing.hardcoded-secret.fileSecrets."jwt_secret_key" = {
           request = config.services.stash.jwtSecretKey.request;
-          content = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
+          providerOptions.content = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
         };
         testing.hardcoded-secret.fileSecrets."session_store_key" = {
           request = config.services.stash.sessionStoreKey.request;
-          content = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
+          providerOptions.content = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
         };
       };
 
