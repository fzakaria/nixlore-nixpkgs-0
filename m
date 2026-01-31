From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] nixos/gitea-actions-runner: move helper functions to a scoped let-in statement in config
Date: Sat, 31 Jan 2026 11:13:21 +0000
Message-ID: <485596.patch.3f792e48e4dd@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596/commits/3f792e48e4dd2e0bc266c5e4de3d4ad8dfb60cd3
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../gitea-actions-runner.nix                  | 34 +++++++++----------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 31051da35ec7..58bc2d6664c3 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -34,24 +34,6 @@ let
   cfg = config.services.gitea-actions-runner;
 
   settingsFormat = pkgs.formats.yaml { };
-
-  # Check whether any runner instance label requires a container runtime
-  # Empty label strings result in the upstream defined defaultLabels, which require docker
-  # https://gitea.com/gitea/act_runner/src/tag/v0.1.5/internal/app/cmd/register.go#L93-L98
-  hasDockerScheme =
-    instance: instance.labels == [ ] || any (label: hasInfix ":docker:" label) instance.labels;
-  wantsContainerRuntime = any hasDockerScheme (attrValues cfg.instances);
-
-  hasHostScheme = instance: any (label: hasSuffix ":host" label) instance.labels;
-
-  # provide shorthands for whether container runtimes are enabled
-  hasDocker = config.virtualisation.docker.enable;
-  hasPodman = config.virtualisation.podman.enable;
-
-  tokenXorTokenFile =
-    instance:
-    (instance.token == null && instance.tokenFile != null)
-    || (instance.token != null && instance.tokenFile == null);
 in
 {
   meta.maintainers = with lib.maintainers; [
@@ -174,6 +156,22 @@ in
   config = mkMerge [
     (mkIf (cfg.instances != { }) (
       let
+        tokenXorTokenFile =
+          instance:
+          (instance.token == null && instance.tokenFile != null)
+          || (instance.token != null && instance.tokenFile == null);
+
+        # Check whether any runner instance label requires a container runtime.
+        # Empty label strings result in the upstream defined defaultLabels, which require docker.
+        # https://gitea.com/gitea/act_runner/src/tag/v0.1.5/internal/app/cmd/register.go#L93-L98
+        hasDockerScheme =
+          instance: instance.labels == [ ] || any (label: hasInfix ":docker:" label) instance.labels;
+        wantsContainerRuntime = any hasDockerScheme (attrValues cfg.instances);
+
+        # provide shorthands for whether container runtimes are enabled and whether host execution is possible.
+        hasDocker = config.virtualisation.docker.enable;
+        hasPodman = config.virtualisation.podman.enable;
+        hasHostScheme = instance: any (label: hasSuffix ":host" label) instance.labels;
       in
       {
         assertions = [
