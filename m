From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] nixos/gitea-actions-runner: use getExe instead of hardcoding the daemon binary path
Date: Sat, 31 Jan 2026 11:13:26 +0000
Message-ID: <485596.patch.07794eaf5a74@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596/commits/07794eaf5a74392b5faf4452b11e4f723e60485b
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../services/continuous-integration/gitea-actions-runner.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index a44a329592aa..a75e3801c144 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -12,6 +12,7 @@ let
     attrValues
     concatStringsSep
     escapeShellArg
+    getExe
     hasInfix
     hasSuffix
     literalExpression
@@ -267,7 +268,7 @@ in
                         rm -v "$INSTANCE_DIR/.runner" || true
 
                         # perform the registration
-                        ${cfg.package}/bin/act_runner register --no-interactive \
+                        ${getExe cfg.package} register --no-interactive \
                           --instance ${escapeShellArg instance.url} \
                           --token "$TOKEN" \
                           --name ${escapeShellArg instance.name} \
@@ -280,7 +281,7 @@ in
 
                     '')
                   ];
-                  ExecStart = "${cfg.package}/bin/act_runner daemon --config ${configFile}";
+                  ExecStart = "${getExe cfg.package} daemon --config ${configFile}";
                   SupplementaryGroups =
                     optionals wantsDocker [
                       "docker"
