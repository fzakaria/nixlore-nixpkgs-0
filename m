From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/30] nixos/tests/contracts: send the file secrets test request through `want`
Date: Fri, 03 Apr 2026 16:53:44 +0000
Message-ID: <506343.patch.bc4466028085@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/bc446602808584dc8b3d5342d5465e675016bd4f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file secrets behavior test wrote the request directly into the
options of the provider and read the response from there. Thus the test
did not use the contracts module, and it worked only with a provider
that has the same option layout as `hardcoded-secret`.

Now the test takes the name of a provider. It sets this provider as
`defaultProvider`, sends the request through `contracts.fileSecrets.want`
and reads the response from `contracts.fileSecrets.results`. Thus the
test also checks the routing, and it can test each provider that
registers in `contracts.fileSecrets.providers`.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 .../contracts/filesecrets/hardcoded-secret.nix |  9 ++-------
 nixos/tests/contracts/filesecrets/test.nix     | 18 +++++++++++-------
 2 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
index 09b83f87addf..c857f442831a 100644
--- a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
+++ b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
@@ -9,12 +9,7 @@ let
 in
 test {
   name = "contracts-secrets-hardcoded-secret";
-  providerRoot = [
-    "testing"
-    "hardcoded-secret"
-    "fileSecrets"
-    "mysecret"
-  ];
+  provider = "hardcoded-secret";
   extraModules = [
     ../../../modules/testing/hardcoded-secret.nix
     (
@@ -24,7 +19,7 @@ test {
         # fails when the provider sets the owner before the user exists.
         test.owner = "secretowner";
         test.group = "secretgroup";
-        testing.hardcoded-secret.fileSecrets.mysecret.providerOptions.content = config.test.content;
+        testing.hardcoded-secret.fileSecrets.test.providerOptions.content = config.test.content;
       }
     )
   ];
diff --git a/nixos/tests/contracts/filesecrets/test.nix b/nixos/tests/contracts/filesecrets/test.nix
index d45b1930efb0..7d6055be0233 100644
--- a/nixos/tests/contracts/filesecrets/test.nix
+++ b/nixos/tests/contracts/filesecrets/test.nix
@@ -5,12 +5,12 @@
   ...
 }:
 let
-  inherit (lib) getAttrFromPath setAttrByPath;
   inherit (lib) mkOption types;
 in
 {
   name,
-  providerRoot,
+  # Name of the provider in `contracts.fileSecrets.providers`.
+  provider,
   extraModules ? [ ],
 }:
 {
@@ -44,11 +44,15 @@ in
       };
 
       config = lib.mkMerge [
-        (setAttrByPath providerRoot {
-          request = {
-            inherit (config.test) owner group mode;
+        {
+          # Send the request through the contracts module, as a consumer does.
+          contracts.fileSecrets = {
+            defaultProvider = config.contracts.fileSecrets.providers.${provider};
+            want.test.request = {
+              inherit (config.test) owner group mode;
+            };
           };
-        })
+        }
         (lib.mkIf (config.test.owner != "root") {
           users.users.${config.test.owner}.isNormalUser = true;
         })
@@ -62,7 +66,7 @@ in
     { nodes, ... }:
     let
       cfg = nodes.machine;
-      inherit (getAttrFromPath providerRoot nodes.machine) response;
+      response = cfg.contracts.fileSecrets.results.test;
     in
     ''
       owner = machine.succeed("stat -c '%U' ${response.path}").strip()
