From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-exporters-deluge: replace activation script by LoadCredential
Date: Mon, 22 Dec 2025 18:25:26 +0000
Message-ID: <473379.patch.ec6a9ab21444@nixpkgs.nixlore.dev>
In-Reply-To: <473379@nixpkgs.nixlore.dev>
References: <473379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473379/commits/ec6a9ab21444b89712a9c0875b1459be398ddc6b
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       | 10 ----------
 .../prometheus/exporters/deluge.nix           | 19 +++++++++++++------
 2 files changed, 13 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index c387bf06c8f6..6898c8107be6 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -571,16 +571,6 @@ in
         services.prometheus.exporters.postfix.group = mkDefault config.services.postfix.setgidGroup;
       })
     ]
-    ++ [
-      (mkIf config.services.prometheus.exporters.deluge.enable {
-        system.activationScripts = {
-          deluge-exported.text = ''
-            mkdir -p /etc/deluge-exporter
-            echo "DELUGE_PASSWORD=$(cat ${config.services.prometheus.exporters.deluge.delugePasswordFile})" > /etc/deluge-exporter/password
-          '';
-        };
-      })
-    ]
     ++ (mapAttrsToList (
       name: conf:
       mkExporterConf {
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/deluge.nix b/nixos/modules/services/monitoring/prometheus/exporters/deluge.nix
index 5297bcd089f5..939d2bcf3b7b 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/deluge.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/deluge.nix
@@ -68,10 +68,20 @@ in
     };
   };
   serviceOpts = {
+    script = ''
+      passwordfile="$CREDENTIALS_DIRECTORY/password-file"
+      if [ -e "$passwordfile" ]; then
+        export DELUGE_PASSWORD="$(cat "$passwordfile")"
+      fi
+
+      exec ${pkgs.prometheus-deluge-exporter}/bin/deluge-exporter
+    '';
+
     serviceConfig = {
-      ExecStart = ''
-        ${pkgs.prometheus-deluge-exporter}/bin/deluge-exporter
-      '';
+      LoadCredential = lib.mkIf (config.services.prometheus.exporters.deluge.delugePasswordFile != null) [
+        "password-file:${config.services.prometheus.exporters.deluge.delugePasswordFile}"
+      ];
+
       Environment = [
         "LISTEN_PORT=${toString cfg.port}"
         "LISTEN_ADDRESS=${toString cfg.listenAddress}"
@@ -86,9 +96,6 @@ in
       ++ lib.optionals cfg.exportPerTorrentMetrics [
         "PER_TORRENT_METRICS=1"
       ];
-      EnvironmentFile = lib.optionalString (
-        cfg.delugePasswordFile != null
-      ) "/etc/deluge-exporter/password";
     };
   };
 }
