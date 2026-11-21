From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] nixos/tests/gitea: clean up unused variables and other linter things
Date: Sat, 21 Nov 2026 21:00:34 +0000
Message-ID: <591472.patch.65b08f3adcc3@nixpkgs.nixlore.dev>
In-Reply-To: <591472@nixpkgs.nixlore.dev>
References: <591472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591472/commits/65b08f3adcc30d33cc75dcac3f820b12dd2b3442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1a810ed78fe9a901d77b544d11f2c080a805845)
---
 nixos/tests/gitea.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index 7da87395cdab..38dda81e0ce5 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -39,7 +39,7 @@ let
 
       nodes = {
         server =
-          { config, pkgs, ... }:
+          { pkgs, ... }:
           {
             virtualisation.memorySize = 2047;
             services.gitea = {
@@ -47,10 +47,12 @@ let
               database = { inherit type; };
               package = pkgs.gitea;
               metricsTokenFile = (pkgs.writeText "metrics_secret" "fakesecret").outPath;
-              settings.service.DISABLE_REGISTRATION = true;
-              settings."repository.signing".SIGNING_KEY = signingPrivateKeyId;
-              settings.actions.ENABLED = true;
-              settings.metrics.ENABLED = true;
+              settings = {
+                "repository.signing".SIGNING_KEY = signingPrivateKeyId;
+                actions.ENABLED = true;
+                metrics.ENABLED = true;
+                service.DISABLE_REGISTRATION = true;
+              };
             };
             environment.systemPackages = [
               pkgs.gitea
@@ -75,12 +77,12 @@ let
             };
           };
         client1 =
-          { config, pkgs, ... }:
+          { pkgs, ... }:
           {
             environment.systemPackages = [ pkgs.git ];
           };
         client2 =
-          { config, pkgs, ... }:
+          { pkgs, ... }:
           {
             environment.systemPackages = [ pkgs.git ];
           };
@@ -92,7 +94,7 @@ let
           inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
           serverSystem = nodes.server.system.build.toplevel;
         in
-        ''
+        /* python */ ''
           GIT_SSH_COMMAND = "ssh -i $HOME/.ssh/privk -o StrictHostKeyChecking=no"
           REPO = "gitea@server:test/repo"
           PRIVK = "${snakeOilPrivateKey}"
