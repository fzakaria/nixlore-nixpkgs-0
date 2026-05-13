From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/gitea-actions-runner: use dynamic binary reference
Date: Wed, 13 May 2026 14:31:44 +0000
Message-ID: <519809.patch.1ee4929585a6@nixpkgs.nixlore.dev>
In-Reply-To: <519809@nixpkgs.nixlore.dev>
References: <519809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519809/commits/1ee4929585a60498e76e3b4769d6607099183710
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace hardcoded act_runner binary path with getExe which
dynamically resolves the binary via meta.mainProgram. This
future-proofs the module against further binary name changes.
Also update URLs from act_runner to runner.
---
 .../continuous-integration/gitea-actions-runner.nix   | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index dd08a89ffcdb..34aa7ee9f2f9 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -12,6 +12,7 @@ let
     attrValues
     concatStringsSep
     escapeShellArg
+    getExe
     hasInfix
     hasSuffix
     optionalAttrs
@@ -36,7 +37,7 @@ let
 
   # Check whether any runner instance label requires a container runtime
   # Empty label strings result in the upstream defined defaultLabels, which require docker
-  # https://gitea.com/gitea/act_runner/src/tag/v0.1.5/internal/app/cmd/register.go#L93-L98
+  # https://gitea.com/gitea/runner/src/tag/v0.1.5/internal/app/cmd/register.go#L93-L98
   hasDockerScheme =
     instance: instance.labels == [ ] || any (label: hasInfix ":docker:" label) instance.labels;
   wantsContainerRuntime = any hasDockerScheme (attrValues cfg.instances);
@@ -123,8 +124,8 @@ in
           };
           settings = mkOption {
             description = ''
-              Configuration for `act_runner daemon`.
-              See <https://gitea.com/gitea/act_runner/src/branch/main/internal/pkg/config/config.example.yaml> for an example configuration
+              Configuration for gitea-runner daemon.
+              See <https://gitea.com/gitea/runner/src/branch/main/internal/pkg/config/config.example.yaml> for an example configuration
             '';
 
             type = types.submodule {
@@ -252,7 +253,7 @@ in
                     rm -v "$INSTANCE_DIR/.runner" || true
 
                     # perform the registration
-                    ${cfg.package}/bin/act_runner register --no-interactive \
+                    ${getExe cfg.package} register --no-interactive \
                       --instance ${escapeShellArg instance.url} \
                       --token "$TOKEN" \
                       --name ${escapeShellArg instance.name} \
@@ -266,7 +267,7 @@ in
 
                 '')
               ];
-              ExecStart = "${cfg.package}/bin/act_runner daemon --config ${configFile}";
+              ExecStart = "${getExe cfg.package} daemon --config ${configFile}";
               SupplementaryGroups =
                 optionals wantsDocker [
                   "docker"
