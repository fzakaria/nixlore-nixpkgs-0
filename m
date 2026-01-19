From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] nixos/prometheus-exporters/junos-czerwonk: replace bash wrapper in `ExecStartPre`
Date: Mon, 19 Jan 2026 14:25:16 +0000
Message-ID: <481640.patch.1ff3ddd3df47@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/1ff3ddd3df477dee1e94f5196361a3aed1bc88ea
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters/junos-czerwonk.nix    | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/junos-czerwonk.nix b/nixos/modules/services/monitoring/prometheus/exporters/junos-czerwonk.nix
index ea3ee895f15c..3337b2124687 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/junos-czerwonk.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/junos-czerwonk.nix
@@ -68,12 +68,8 @@ in
       DynamicUser = false;
       EnvironmentFile = mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
       RuntimeDirectory = "prometheus-junos-czerwonk-exporter";
-      ExecStartPre = [
-        "${pkgs.writeShellScript "subst-secrets-junos-czerwonk-exporter" ''
-          umask 0077
-          ${pkgs.envsubst}/bin/envsubst -i ${configFile} -o ''${RUNTIME_DIRECTORY}/junos-exporter.json
-        ''}"
-      ];
+      RuntimeDirectoryMode = "0700";
+      ExecStartPre = "${pkgs.envsubst}/bin/envsubst -i ${configFile} -o \"\${RUNTIME_DIRECTORY}\"/junos-exporter.json";
       ExecStart = ''
         ${pkgs.prometheus-junos-czerwonk-exporter}/bin/junos_exporter \
           -web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
