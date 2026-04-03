From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/30] nixos/stash: put contract requests in `want.stash`
Date: Fri, 03 Apr 2026 16:53:48 +0000
Message-ID: <506343.patch.12208e7455d1@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/12208e7455d1261454cea1ac9013c5ae09ee0070
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The secrets of `services.stash` go in `contracts.fileSecrets.want.stash.<option>`, and not in `want.stash-<option>`.
With `testing.hardcoded-secret`, the secret files are in `/run/hardcodedsecrets/stash/`.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 nixos/doc/manual/development/contracts.md |  8 ++++----
 nixos/modules/services/web-apps/stash.nix |  8 ++++----
 nixos/tests/stash.nix                     | 12 ++++++------
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index 3b237d4045e8..7d5c98f33782 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -212,7 +212,7 @@ in
     };
   };
 
-  config.contracts.fileSecrets.want.stash-passwordFile = {
+  config.contracts.fileSecrets.want.stash.passwordFile = {
     inherit (cfg.passwordFile) request;
   };
 }
@@ -227,8 +227,8 @@ Example, with the consumer from the example before and the provider `testing.har
 { config, ... }:
 {
   contracts.fileSecrets.defaultProvider = config.contracts.fileSecrets.providers.hardcoded-secret;
-  services.stash.passwordFile.response = config.contracts.fileSecrets.results.stash-passwordFile;
-  testing.hardcoded-secret.fileSecrets.stash-passwordFile.providerOptions.content = "MyPassword";
+  services.stash.passwordFile.response = config.contracts.fileSecrets.results.stash.passwordFile;
+  testing.hardcoded-secret.fileSecrets.stash.passwordFile.providerOptions.content = "MyPassword";
 }
 ```
 
@@ -239,7 +239,7 @@ To send one entry to a different provider, set `instances` at the path of the en
 ```nix
 { config, ... }:
 {
-  contracts.fileSecrets.instances.stash-passwordFile =
+  contracts.fileSecrets.instances.stash.passwordFile =
     config.contracts.fileSecrets.providers.other-provider;
 }
 ```
diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 1e07732d68a0..c3688d8aea21 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -508,14 +508,14 @@ in
   config = mkIf cfg.enable {
     # Send the request of each secret option that uses the contract to `want`.
     # The user sets the `response`, for example from `results`.
-    contracts.fileSecrets.want = {
-      stash-passwordFile = mkIf (lib.contract.isInstance cfg.passwordFile) {
+    contracts.fileSecrets.want.stash = {
+      passwordFile = mkIf (lib.contract.isInstance cfg.passwordFile) {
         inherit (cfg.passwordFile) request;
       };
-      stash-jwtSecretKey = mkIf (lib.contract.isInstance cfg.jwtSecretKey) {
+      jwtSecretKey = mkIf (lib.contract.isInstance cfg.jwtSecretKey) {
         inherit (cfg.jwtSecretKey) request;
       };
-      stash-sessionStoreKey = mkIf (lib.contract.isInstance cfg.sessionStoreKey) {
+      sessionStoreKey = mkIf (lib.contract.isInstance cfg.sessionStoreKey) {
         inherit (cfg.sessionStoreKey) request;
       };
     };
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
index 4c07185a994e..592953d18d8e 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -17,9 +17,9 @@ import ./make-test-python.nix (
           enable = true;
 
           username = "test";
-          passwordFile.response = config.contracts.fileSecrets.results.stash-passwordFile;
-          jwtSecretKey.response = config.contracts.fileSecrets.results.stash-jwtSecretKey;
-          sessionStoreKey.response = config.contracts.fileSecrets.results.stash-sessionStoreKey;
+          passwordFile.response = config.contracts.fileSecrets.results.stash.passwordFile;
+          jwtSecretKey.response = config.contracts.fileSecrets.results.stash.jwtSecretKey;
+          sessionStoreKey.response = config.contracts.fileSecrets.results.stash.sessionStoreKey;
 
           plugins =
             let
@@ -66,9 +66,9 @@ import ./make-test-python.nix (
         };
         contracts.fileSecrets.defaultProvider = config.contracts.fileSecrets.providers.hardcoded-secret;
         testing.hardcoded-secret.fileSecrets = {
-          stash-passwordFile.providerOptions.content = "MyPassword";
-          stash-jwtSecretKey.providerOptions.content = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
-          stash-sessionStoreKey.providerOptions.content = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
+          stash.passwordFile.providerOptions.content = "MyPassword";
+          stash.jwtSecretKey.providerOptions.content = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
+          stash.sessionStoreKey.providerOptions.content = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
         };
       };
 
