From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] nixos/prometheus-exporters/mail: replace bash wrapper in `ExecStartPre`
Date: Mon, 19 Jan 2026 14:25:20 +0000
Message-ID: <481640.patch.af25e101adba@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/af25e101adba328481c0aeaaf5781e4a35036f69
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters/mail.nix       | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mail.nix b/nixos/modules/services/monitoring/prometheus/exporters/mail.nix
index 61ca738fdd31..499898e51330 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/mail.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/mail.nix
@@ -199,17 +199,15 @@ in
       DynamicUser = false;
       EnvironmentFile = mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
       RuntimeDirectory = "prometheus-mail-exporter";
+      RuntimeDirectoryMode = "0700";
       ExecStartPre = [
-        "${pkgs.writeShellScript "subst-secrets-mail-exporter" ''
-          umask 0077
-          ${pkgs.envsubst}/bin/envsubst -i ${configFile} -o ''${RUNTIME_DIRECTORY}/mail-exporter.json
-        ''}"
+        "'${pkgs.envsubst}/bin/envsubst' -i '${configFile}' -o \"\${RUNTIME_DIRECTORY}/mail-exporter.json\""
       ];
       ExecStart = ''
-        ${pkgs.prometheus-mail-exporter}/bin/mailexporter \
-          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
-          --web.telemetry-path ${cfg.telemetryPath} \
-          --config.file ''${RUNTIME_DIRECTORY}/mail-exporter.json \
+        '${pkgs.prometheus-mail-exporter}/bin/mailexporter' \
+          --web.listen-address '${cfg.listenAddress}:${toString cfg.port}' \
+          --web.telemetry-path '${cfg.telemetryPath}' \
+          --config.file "''${RUNTIME_DIRECTORY}/mail-exporter.json" \
           ${concatStringsSep " \\\n  " cfg.extraFlags}
       '';
     };
