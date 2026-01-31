From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] nixos/gitea-actions-runner: improve assertion messages
Date: Sat, 31 Jan 2026 11:13:28 +0000
Message-ID: <485596.patch.fb21b879e006@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596/commits/fb21b879e0061befbb7a7e6f1e8f338f35f34fa5
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../services/continuous-integration/gitea-actions-runner.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 3ae4d4762e15..addda0768f99 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -191,11 +191,11 @@ in
         assertions = [
           {
             assertion = any tokenXorTokenFile (attrValues cfg.instances);
-            message = "Instances of gitea-actions-runner can have `token` or `tokenFile`, not both.";
+            message = "Gitea Actions Runner instances may have either a `token` or a `tokenFile` configured, but not both simultaneously.";
           }
           {
             assertion = anyWantsContainerRuntime -> hasDocker || hasPodman;
-            message = "Label configuration on gitea-actions-runner instance requires either docker or podman.";
+            message = "At least one of the configured Gitea Actions Runner instances require a container hypervisor, but neither Docker nor Podman are enabled.";
           }
         ];
 
