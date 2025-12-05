From: "Eduardo Maia" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/prometheus: init speedtest-ookla-exporter
Date: Fri, 05 Dec 2025 03:03:23 +0000
Message-ID: <467982.patch.e7f146a62b87@nixpkgs.nixlore.dev>
In-Reply-To: <467982@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982/commits/e7f146a62b87d87a766f17c988cd2c72fc079915
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces a new NixOS module for the Prometheus Ookla speedtest exporter, allowing configuration of debug mode and refresh interval. Named `speedtest-ookla` (not `speedtest`) since that option is already taken by an unrelated exporter (podocarp/speedtest_exporter).
---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/speedtest-ookla.nix  | 64 +++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/speedtest-ookla.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index b1d7f62b582e..ccb491811619 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -121,6 +121,7 @@ let
         "smokeping"
         "snmp"
         "speedtest"
+        "speedtest-ookla"
         "sql"
         "statsd"
         "storagebox"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/speedtest-ookla.nix b/nixos/modules/services/monitoring/prometheus/exporters/speedtest-ookla.nix
new file mode 100644
index 000000000000..9c2faccd86b1
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/speedtest-ookla.nix
@@ -0,0 +1,64 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    concatStringsSep
+    makeBinPath
+    mkOption
+    optionalString
+    types
+    ;
+
+  cfg = config.services.prometheus.exporters.speedtest-ookla;
+in
+{
+  port = 9876;
+
+  extraOpts = with types; {
+    debug = mkOption {
+      type = bool;
+      default = false;
+      description = ''
+        Print debug information.
+      '';
+    };
+
+    refreshInterval = mkOption {
+      type = str;
+      default = "30m";
+      example = "1h";
+      description = ''
+        Refresh interval for the speedtest. It will cache the results for the given duration.
+      '';
+    };
+  };
+
+  serviceOpts = {
+    serviceConfig = {
+      StateDirectoryMode = "0750";
+      StateDirectory = "prometheus-speedtest-ookla-exporter";
+      WorkingDirectory = "/var/lib/prometheus-speedtest-ookla-exporter";
+
+      Environment = [
+        "PATH=${makeBinPath [ pkgs.ookla-speedtest ]}:$PATH"
+        "HOME=/var/lib/prometheus-speedtest-ookla-exporter"
+      ];
+
+      ExecStart = concatStringsSep " " (
+        [
+          "${pkgs.prometheus-speedtest-ookla-exporter}/bin/speedtest-exporter"
+          "--bind ${cfg.listenAddress}:${toString cfg.port}"
+          "--refresh.interval ${cfg.refreshInterval}"
+          (optionalString cfg.debug "--debug")
+        ]
+        ++ cfg.extraFlags
+      );
+    };
+  };
+}
