From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] nixos/tests/gitea: pick test changes from https://github.com/NixOS/nixpkgs/commit/47453ae5447395398ea0ac1fdeff22aa26a1a874
Date: Sat, 21 Nov 2026 21:00:40 +0000
Message-ID: <591472.patch.b2ae19b78478@nixpkgs.nixlore.dev>
In-Reply-To: <591472@nixpkgs.nixlore.dev>
References: <591472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591472/commits/b2ae19b784786e02f8fdf227f25e31dc375396e4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(partial cherry picked from commit 47453ae5447395398ea0ac1fdeff22aa26a1a874)
---
 nixos/tests/all-tests.nix |  5 +----
 nixos/tests/gitea.nix     | 25 ++++++++++++++++---------
 2 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2cd75eaae817..3811aa921a09 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -661,10 +661,7 @@ in
   ghostunnel-modular = runTest ./ghostunnel-modular.nix;
   git-pages-modular = runTest ./git-pages.nix;
   gitdaemon = runTest ./gitdaemon.nix;
-  gitea = import ./gitea.nix {
-    inherit pkgs runTest;
-    inherit (pkgs) lib;
-  };
+  gitea = handleTest ./gitea.nix { giteaPackage = pkgs.gitea; };
   github-runner = runTest ./github-runner.nix;
   gitlab = import ./gitlab {
     inherit runTest;
diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index 4fd0d16ece41..a8a223fa1eca 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -1,5 +1,5 @@
 {
-  pkgs,
+  gitea,
   lib,
   runTest,
   ...
@@ -28,10 +28,18 @@ let
   ];
   makeGiteaTest =
     type:
-    lib.nameValuePair type (runTest {
-      name = "${pkgs.gitea.pname}-${type}";
+    runTest {
+      imports = [
+        module
+      ];
+      name = "${gitea.pname}-${type}";
+      nodes.server.services.gitea.settings.database = { inherit type; };
+    };
+  module =
+    { config, ... }:
+    {
       meta = {
-        inherit (pkgs.gitea.meta) maintainers;
+        inherit (gitea.meta) maintainers;
       };
 
       nodes = {
@@ -42,7 +50,6 @@ let
             services = {
               gitea = {
                 enable = true;
-                database = { inherit type; };
                 package = pkgs.gitea;
                 metricsTokenFile = (pkgs.writeText "metrics_secret" "fakesecret").outPath;
                 settings = {
@@ -70,7 +77,7 @@ let
 
       testScript =
         let
-          inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
+          inherit (import ./ssh-keys.nix config.node.pkgs) snakeOilPrivateKey snakeOilPublicKey;
         in
         /* python */ ''
           GIT_SSH_COMMAND = "ssh -i $HOME/.ssh/privk -o StrictHostKeyChecking=no"
@@ -98,7 +105,7 @@ let
 
           server.succeed(
               "su -l gitea -c 'gpg --homedir /var/lib/gitea/data/home/.gnupg "
-              + "--import ${toString (pkgs.writeText "gitea.key" signingPrivateKey)}'"
+              + "--import ${toString (config.node.pkgs.writeText "gitea.key" signingPrivateKey)}'"
           )
 
           assert "BEGIN PGP PUBLIC KEY BLOCK" in server.succeed("curl http://localhost:3000/api/v1/signing-key.gpg")
@@ -150,7 +157,7 @@ let
                              + 'http://localhost:3000/metrics '
                              + '| grep gitea_accesses')
         '';
-    });
+    };
 in
 
-lib.listToAttrs (map makeGiteaTest supportedDbTypes)
+lib.genAttrs supportedDbTypes makeGiteaTest
