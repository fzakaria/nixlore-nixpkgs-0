From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/gitea-actions-runner: add handling for `cache.external_secret_file`
Date: Wed, 02 Sep 2026 05:57:38 +0000
Message-ID: <559010.patch.94e0bfb3282b@nixpkgs.nixlore.dev>
In-Reply-To: <559010@nixpkgs.nixlore.dev>
References: <559010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559010/commits/94e0bfb3282b472557ae4e0a886eb88e4f827c0b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gitea-actions-runner.nix                  | 26 +++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index d8795c447343..4e1c2e1c5875 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -134,6 +134,14 @@ in
 
             type = types.submodule {
               freeformType = settingsFormat.type;
+
+              options.cache.external_secret_file = mkOption {
+                type = nullOr (either str path);
+                default = null;
+                description = ''
+                  Path to a file containing the shared secret for an external cache server.
+                '';
+              };
             };
 
             default = { };
@@ -194,7 +202,18 @@ in
             wantsHost = hasHostScheme instance;
             wantsDocker = wantsContainerRuntime && config.virtualisation.docker.enable;
             wantsPodman = wantsContainerRuntime && config.virtualisation.podman.enable;
-            configFile = settingsFormat.generate "config.yaml" instance.settings;
+            configFile =
+              let
+                credentialsDirectory = "/run/credentials/gitea-runner-${escapeSystemdPath name}.service";
+              in
+              settingsFormat.generate "config.yaml" (
+                if instance.settings.cache.external_secret_file != null then
+                  lib.recursiveUpdate instance.settings {
+                    cache.external_secret_file = "${credentialsDirectory}/external-secret";
+                  }
+                else
+                  instance.settings
+              );
           in
           nameValuePair "gitea-runner-${escapeSystemdPath name}" {
             inherit (instance) enable;
@@ -296,7 +315,10 @@ in
                     else
                       pkgs.writeText "gitea-runner-${name}-token" instance.token;
                 in
-                "token:${tokenCredentialSource}";
+                [ "token:${tokenCredentialSource}" ]
+                ++ optionals (instance.settings.cache.external_secret_file != null) [
+                  "external-secret:${instance.settings.cache.external_secret_file}"
+                ];
               RuntimeDirectory = "gitea-runner/${name}";
               RuntimeDirectoryMode = "0700";
             };
