From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/beszel: fix agent status check
Date: Tue, 24 Mar 2026 09:37:33 +0000
Message-ID: <502981.patch.1f783011e711@nixpkgs.nixlore.dev>
In-Reply-To: <502981@nixpkgs.nixlore.dev>
References: <502981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502981/commits/1f783011e7114f5004f8d2b244f530a39e88991c
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b7097ba9d3a31d902e6acff965535ae53b37981a)
---
 nixos/tests/beszel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/beszel.nix b/nixos/tests/beszel.nix
index d97108ac2c00..fbc6418c985a 100644
--- a/nixos/tests/beszel.nix
+++ b/nixos/tests/beszel.nix
@@ -114,6 +114,6 @@
         agentHost.succeed("/run/current-system/specialisation/agent/bin/switch-to-configuration switch")
         agentHost.wait_for_unit("beszel-agent.service")
         agentHost.wait_until_succeeds("journalctl -eu beszel-agent --grep 'SSH connection established'")
-        agentHost.wait_until_succeeds(f'curl -H \'Authorization: {user["token"]}\' -f ${agentCfg.environment.HUB_URL}/api/collections/systems/records | grep agentHost')
+        agentHost.wait_until_succeeds(f'curl -H \'Authorization: {user["token"]}\' -f ${agentCfg.environment.HUB_URL}/api/collections/systems/records | jq -e \'.items[].status == "up"\' ')
     '';
 }
