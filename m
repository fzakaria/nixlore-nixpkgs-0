From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] nixos/gitea-actions-runner: clarify scope of container hypervisor functions and deduplicate checks
Date: Sat, 31 Jan 2026 11:13:23 +0000
Message-ID: <485596.patch.8d7d64818326@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596/commits/8d7d6481832616a9059b2d1549a377cb0c766295
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../continuous-integration/gitea-actions-runner.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 9adac752f224..9375a7ff7ab9 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -167,7 +167,7 @@ in
         # https://gitea.com/gitea/act_runner/src/tag/v0.1.5/internal/app/cmd/register.go#L93-L98
         hasDockerScheme =
           instance: instance.labels == [ ] || any (label: hasInfix ":docker:" label) instance.labels;
-        wantsContainerRuntime = any hasDockerScheme (attrValues cfg.instances);
+        anyWantsContainerRuntime = any hasDockerScheme (attrValues cfg.instances);
 
         # provide shorthands for whether container runtimes are enabled and whether host execution is possible.
         hasDocker = config.virtualisation.docker.enable;
@@ -181,7 +181,7 @@ in
             message = "Instances of gitea-actions-runner can have `token` or `tokenFile`, not both.";
           }
           {
-            assertion = wantsContainerRuntime -> hasDocker || hasPodman;
+            assertion = anyWantsContainerRuntime -> hasDocker || hasPodman;
             message = "Label configuration on gitea-actions-runner instance requires either docker or podman.";
           }
         ];
@@ -193,8 +193,8 @@ in
               let
                 wantsContainerRuntime = hasDockerScheme instance;
                 wantsHost = hasHostScheme instance;
-                wantsDocker = wantsContainerRuntime && config.virtualisation.docker.enable;
-                wantsPodman = wantsContainerRuntime && config.virtualisation.podman.enable;
+                wantsDocker = wantsContainerRuntime && hasDocker;
+                wantsPodman = wantsContainerRuntime && hasPodman;
                 configFile = settingsFormat.generate "config.yaml" instance.settings;
               in
               nameValuePair "gitea-runner-${escapeSystemdPath name}" {
