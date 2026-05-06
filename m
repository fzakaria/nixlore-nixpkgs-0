From: "Mel Zuser" <mel.zuser@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/38] nixos/buildkite-agents: add user option
Date: Wed, 06 May 2026 22:22:31 +0000
Message-ID: <517462.patch.5b81c655434f@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/5b81c655434f3ba22a50aca00c5ee985d5c6ae86
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildkite-agents.nix                       | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 6c020f8d98dd..5557ab097396 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -46,6 +46,12 @@ let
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
@@ -173,26 +179,26 @@ in
 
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
@@ -236,7 +242,7 @@ in
 
         serviceConfig = {
           ExecStart = "${cfg.package}/bin/buildkite-agent start --config ${cfg.dataDir}/buildkite-agent.cfg";
-          User = "buildkite-agent-${name}";
+          User = cfg.user;
           RestartSec = 5;
           Restart = "on-failure";
           TimeoutSec = 10;
