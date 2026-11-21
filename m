From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] nixos/tests/gitea: remove specialisation
Date: Sat, 21 Nov 2026 21:00:37 +0000
Message-ID: <591472.patch.adcf82fc30e5@nixpkgs.nixlore.dev>
In-Reply-To: <591472@nixpkgs.nixlore.dev>
References: <591472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591472/commits/adcf82fc30e55800e7bc008c183e22a0e88be762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn't add anything to the test and just increased eval time and resource usage.

(cherry picked from commit 49686c0bae352e6552ef6eeedac56a57284a9911)
---
 nixos/tests/gitea.nix | 44 ++++++++++++++++++++-----------------------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index eb6583cd0437..81177059b171 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -40,29 +40,21 @@ let
           { pkgs, ... }:
           {
             virtualisation.memorySize = 2047;
-            services.gitea = {
-              enable = true;
-              database = { inherit type; };
-              package = pkgs.gitea;
-              metricsTokenFile = (pkgs.writeText "metrics_secret" "fakesecret").outPath;
-              settings = {
-                "repository.signing".SIGNING_KEY = signingPrivateKeyId;
-                actions.ENABLED = true;
-                metrics.ENABLED = true;
-                service.DISABLE_REGISTRATION = true;
+            services = {
+              gitea = {
+                enable = true;
+                database = { inherit type; };
+                package = pkgs.gitea;
+                metricsTokenFile = (pkgs.writeText "metrics_secret" "fakesecret").outPath;
+                settings = {
+                  "repository.signing".SIGNING_KEY = signingPrivateKeyId;
+                  actions.ENABLED = true;
+                  metrics.ENABLED = true;
+                  service.DISABLE_REGISTRATION = true;
+                };
               };
-            };
-            environment.systemPackages = [
-              pkgs.gitea
-              pkgs.gnupg
-              pkgs.jq
-            ];
-            services.openssh.enable = true;
 
-            specialisation.runner = {
-              inheritParentConfig = true;
-
-              configuration.services.gitea-actions-runner.instances."test" = {
+              gitea-actions-runner.instances."test" = {
                 enable = true;
                 name = "ci";
                 url = "http://localhost:3000";
@@ -72,7 +64,14 @@ let
                 ];
                 tokenFile = "/var/lib/gitea/runner_token";
               };
+
+              openssh.enable = true;
             };
+            environment.systemPackages = [
+              pkgs.gitea
+              pkgs.gnupg
+              pkgs.jq
+            ];
           };
         client =
           { pkgs, ... }:
@@ -82,10 +81,8 @@ let
       };
 
       testScript =
-        { nodes, ... }:
         let
           inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
-          serverSystem = nodes.server.system.build.toplevel;
         in
         /* python */ ''
           GIT_SSH_COMMAND = "ssh -i $HOME/.ssh/privk -o StrictHostKeyChecking=no"
@@ -169,7 +166,6 @@ let
               server.succeed(
                   "su -l gitea -c 'GITEA_WORK_DIR=/var/lib/gitea gitea actions generate-runner-token' | sed 's/^/TOKEN=/' | tee /var/lib/gitea/runner_token"
               )
-              server.succeed("${serverSystem}/specialisation/runner/bin/switch-to-configuration test")
               server.wait_for_unit("gitea-runner-test.service")
               server.succeed("journalctl -o cat -u gitea-runner-test.service | grep -q 'Runner registered successfully'")
         '';
