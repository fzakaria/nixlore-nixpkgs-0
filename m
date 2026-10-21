From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/beszel.agent: grant journal access for systemd service logs
Date: Wed, 21 Oct 2026 21:53:23 +0000
Message-ID: <577045.patch.25020af1cc55@nixpkgs.nixlore.dev>
In-Reply-To: <577045@nixpkgs.nixlore.dev>
References: <577045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577045/commits/25020af1cc5515886b3845073c22cf140d0ad360
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

beszel 0.21.0 shows systemd journal entries in the service details,
but the agent only enables this when it can run journalctl against the
system journal. Add the agent to the systemd-journal group unless
SKIP_SYSTEMD or the new SKIP_SYSTEMD_LOGS option is set, and check in
the NixOS test that the agent reports journal access to the hub.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 nixos/modules/services/monitoring/beszel-agent.nix | 14 +++++++++++++-
 nixos/tests/beszel.nix                             |  1 +
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
index dda4e96306c1..88ca335e953d 100644
--- a/nixos/modules/services/monitoring/beszel-agent.nix
+++ b/nixos/modules/services/monitoring/beszel-agent.nix
@@ -130,6 +130,15 @@ in
               Enabling this option will skip systemd tracking and its setup in NixOS.
             '';
           };
+          SKIP_SYSTEMD_LOGS = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = ''
+              Whether to disable systemd service logs.
+              Enabling this option stops the agent from reading the system journal
+              and drops its membership in the `systemd-journal` group.
+            '';
+          };
           SKIP_GPU = lib.mkOption {
             type = lib.types.bool;
             default = false;
@@ -269,7 +278,10 @@ in
           ++ lib.optionals (
             config.virtualisation.podman.enable && config.virtualisation.podman.dockerSocket.enable
           ) [ "podman" ]
-          ++ lib.optionals cfg.smartmon.enable [ "disk" ];
+          ++ lib.optionals cfg.smartmon.enable [ "disk" ]
+          ++ lib.optionals (!cfg.environment.SKIP_SYSTEMD && !cfg.environment.SKIP_SYSTEMD_LOGS) [
+            "systemd-journal"
+          ];
 
         DynamicUser = true;
         User = "beszel-agent";
diff --git a/nixos/tests/beszel.nix b/nixos/tests/beszel.nix
index d39c5c6042a8..0fcd78f7043b 100644
--- a/nixos/tests/beszel.nix
+++ b/nixos/tests/beszel.nix
@@ -166,6 +166,7 @@
         agentHost.wait_for_unit("beszel-agent.service")
         agentHost.wait_until_succeeds("journalctl -eu beszel-agent --grep 'SSH connection established'")
         agentHost.wait_until_succeeds(f'curl -H \'Authorization: {user["token"]}\' -f ${agentCfg.environment.HUB_URL}/api/collections/systems/records | jq -e \'.items[].status == "up"\' ')
+        agentHost.wait_until_succeeds(f'curl -H \'Authorization: {user["token"]}\' -f ${agentCfg.environment.HUB_URL}/api/collections/systems/records | jq -e \'.items[].info.jl == true\' ')
 
       with subtest("Agent stays sandboxed without a GPU"):
         agentHost.succeed("systemctl show beszel-agent -p PrivateDevices --value | grep -qx yes")
