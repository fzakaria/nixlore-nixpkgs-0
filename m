From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] nixos/stash: send secret requests to `contracts.fileSecrets.want`
Date: Fri, 03 Apr 2026 16:53:42 +0000
Message-ID: <506343.patch.b8c85b1969fc@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/b8c85b1969fc2c8e8a8af9b674a3ac8b6defabd7
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each secret option of stash that uses the contract now sends its request to `contracts.fileSecrets.want."stash-<option>"`.

Routing is opt-in. The secret options do not get a default `response` from `contracts.fileSecrets.results`, because a provider such as `testing.hardcoded-secret` is not safe for production. The user sets `contracts.fileSecrets.defaultProvider`, sets the `response` of each secret option from `results`, and sets the options of the provider. The test now uses this.

The consumer module example in the contracts chapter is now a simplified version of stash.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 nixos/doc/manual/development/contracts.md | 17 +++++++--------
 nixos/modules/services/web-apps/stash.nix | 10 +++++++++
 nixos/tests/stash.nix                     | 25 ++++++++---------------
 3 files changed, 27 insertions(+), 25 deletions(-)

diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index 7c40651108f6..1ab357ea3bd3 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -179,22 +179,22 @@ Example, a provider with the provider option at `services.bar.secrets.files`:
 ```
 
 A consumer module sends the `request` of its options to `want`.
-Example, a consumer option `services.foo.secret` of the contract type `fileSecrets`:
+Example, a simplified version of the consumer option `services.stash.passwordFile`:
 
 ```nix
 { config, lib, ... }:
 let
-  cfg = config.services.foo;
+  cfg = config.services.stash;
 in
 {
-  options.services.foo.secret = lib.mkOption {
+  options.services.stash.passwordFile = lib.mkOption {
     type = lib.types.submodule {
       imports = [ lib.contracts.fileSecrets.interface ];
     };
   };
 
-  config.contracts.fileSecrets.want.foo-secret = {
-    inherit (cfg.secret) request;
+  config.contracts.fileSecrets.want.stash-passwordFile = {
+    inherit (cfg.passwordFile) request;
   };
 }
 ```
@@ -208,8 +208,8 @@ Example, with the consumer from the example before and the provider `testing.har
 { config, ... }:
 {
   contracts.fileSecrets.defaultProvider = config.contracts.fileSecrets.providers.hardcoded-secret;
-  services.foo.secret.response = config.contracts.fileSecrets.results.foo-secret;
-  testing.hardcoded-secret.fileSecrets.foo-secret.providerOptions.content = "MyPassword";
+  services.stash.passwordFile.response = config.contracts.fileSecrets.results.stash-passwordFile;
+  testing.hardcoded-secret.fileSecrets.stash-passwordFile.providerOptions.content = "MyPassword";
 }
 ```
 
@@ -220,7 +220,8 @@ To send one entry to a different provider, set `instances.<name>` to that provid
 ```nix
 { config, ... }:
 {
-  contracts.fileSecrets.instances.foo-secret = config.contracts.fileSecrets.providers.other-provider;
+  contracts.fileSecrets.instances.stash-passwordFile =
+    config.contracts.fileSecrets.providers.other-provider;
 }
 ```
 
diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 6200ae01ffcc..30087fbf87bf 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -506,6 +506,16 @@ in
   };
 
   config = mkIf cfg.enable {
+    # Send the request of each secret option that uses the contract to `want`.
+    # The user sets the `response`, for example from `results`.
+    contracts.fileSecrets.want = {
+      stash-passwordFile = mkIf (lib.isAttrs cfg.passwordFile) { inherit (cfg.passwordFile) request; };
+      stash-jwtSecretKey = mkIf (lib.isAttrs cfg.jwtSecretKey) { inherit (cfg.jwtSecretKey) request; };
+      stash-sessionStoreKey = mkIf (lib.isAttrs cfg.sessionStoreKey) {
+        inherit (cfg.sessionStoreKey) request;
+      };
+    };
+
     assertions = [
       {
         assertion =
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
index 56ff6f9f047a..4c07185a994e 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -17,12 +17,9 @@ import ./make-test-python.nix (
           enable = true;
 
           username = "test";
-          passwordFile.response = config.testing.hardcoded-secret.fileSecrets."stash-password".response;
-
-          jwtSecretKey.response.path =
-            config.testing.hardcoded-secret.fileSecrets."jwt_secret_key".response.path;
-          sessionStoreKey.response.path =
-            config.testing.hardcoded-secret.fileSecrets."session_store_key".response.path;
+          passwordFile.response = config.contracts.fileSecrets.results.stash-passwordFile;
+          jwtSecretKey.response = config.contracts.fileSecrets.results.stash-jwtSecretKey;
+          sessionStoreKey.response = config.contracts.fileSecrets.results.stash-sessionStoreKey;
 
           plugins =
             let
@@ -67,17 +64,11 @@ import ./make-test-python.nix (
             stash = [ { path = "/srv"; } ];
           };
         };
-        testing.hardcoded-secret.fileSecrets."stash-password" = {
-          request = config.services.stash.passwordFile.request;
-          providerOptions.content = "MyPassword";
-        };
-        testing.hardcoded-secret.fileSecrets."jwt_secret_key" = {
-          request = config.services.stash.jwtSecretKey.request;
-          providerOptions.content = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
-        };
-        testing.hardcoded-secret.fileSecrets."session_store_key" = {
-          request = config.services.stash.sessionStoreKey.request;
-          providerOptions.content = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
+        contracts.fileSecrets.defaultProvider = config.contracts.fileSecrets.providers.hardcoded-secret;
+        testing.hardcoded-secret.fileSecrets = {
+          stash-passwordFile.providerOptions.content = "MyPassword";
+          stash-jwtSecretKey.providerOptions.content = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
+          stash-sessionStoreKey.providerOptions.content = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
         };
       };
 
