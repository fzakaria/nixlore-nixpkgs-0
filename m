From: "Kyle Franz" <kyle@chefrobotics.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/datadog-agent: fix data directory and upload retrying
Date: Tue, 04 Nov 2025 22:25:56 +0000
Message-ID: <458627.patch.5a49139d2b5f@nixpkgs.nixlore.dev>
In-Reply-To: <458627@nixpkgs.nixlore.dev>
References: <458627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458627/commits/5a49139d2b5f1642e0bedbd22a0bdc2284a42ec9
X-GitHub-Login: chef-kyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default data directory for dd-agent is in /opt and thus not
compatible with NixOS. Fix it by letting systemd create a suitable
directory and pointing datadog at that directory.
---
 nixos/modules/services/monitoring/datadog-agent.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
index dd943d4cf7dd..a86d9c4c5b17 100644
--- a/nixos/modules/services/monitoring/datadog-agent.nix
+++ b/nixos/modules/services/monitoring/datadog-agent.nix
@@ -315,7 +315,13 @@ in
             export DD_API_KEY=$(head -n 1 ${cfg.apiKeyFile})
             exec ${datadogPkg}/bin/agent run -c /etc/datadog-agent/datadog.yaml
           '';
-          serviceConfig.PermissionsStartOnly = true;
+          serviceConfig = {
+            PermissionsStartOnly = true;
+            StateDirectory = "datadog-agent";
+          };
+          environment = {
+            DD_RUN_PATH = "%S/datadog-agent";
+          };
         };
 
         dd-jmxfetch = lib.mkIf (lib.hasAttr "jmx" cfg.checks) (makeService {
