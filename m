From: "Mel Zuser" <mel.zuser@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/56] nixos/buildkite-agents: add user option
Date: Tue, 22 Jul 2025 00:23:23 +0000
Message-ID: <427276.patch.0799e6532e11@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/0799e6532e11393ffbcddd4ad5799e1134d55abc
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildkite-agents.nix                       | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index abef4dff3ea3..8f9eb8f9077b 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -51,6 +51,12 @@ let
           type = lib.types.str;
         };
 
+        user = lib.mkOption {
+          default = "buildkite-agent-${name}";
+          description = "The username of the agent";
+          type = lib.types.passwdEntry lib.types.str;
+        };
+
         extraGroups = lib.mkOption {
           default = [ "keys" ];
           description = "Groups the user for this buildkite agent should belong to";
@@ -178,26 +184,26 @@ in
 
   config.users.users = mapAgents (
     name: cfg: {
-      "buildkite-agent-${name}" = {
-        name = "buildkite-agent-${name}";
+      ${cfg.user} = {
+        name = cfg.user;
         home = cfg.dataDir;
         createHome = true;
         description = "Buildkite agent user";
         extraGroups = cfg.extraGroups;
         isSystemUser = true;
-        group = "buildkite-agent-${name}";
+        group = cfg.user;
       };
     }
   );
   config.users.groups = mapAgents (
     name: cfg: {
-      "buildkite-agent-${name}" = { };
+      ${cfg.user} = { };
     }
   );
 
   config.systemd.services = mapAgents (
     name: cfg: {
-      "buildkite-agent-${name}" = {
+      ${cfg.user} = {
         description = "Buildkite Agent";
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ];
@@ -241,7 +247,7 @@ in
 
         serviceConfig = {
           ExecStart = "${cfg.package}/bin/buildkite-agent start --config ${cfg.dataDir}/buildkite-agent.cfg";
-          User = "buildkite-agent-${name}";
+          User = cfg.user;
           RestartSec = 5;
           Restart = "on-failure";
           TimeoutSec = 10;
