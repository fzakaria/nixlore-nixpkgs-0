From: "Eduardo Maia" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/prometheus: init fastcom-exporter
Date: Wed, 03 Dec 2025 02:09:13 +0000
Message-ID: <467350.patch.15ef77787488@nixpkgs.nixlore.dev>
In-Reply-To: <467350@nixpkgs.nixlore.dev>
References: <467350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467350/commits/15ef7778748824e67fe358607ad66738837fe9a2
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces a new NixOS module for the Prometheus Fast.com speedtest exporter, allowing configuration of debug mode and refresh interval.
---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/fastcom.nix          | 54 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/fastcom.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index b1d7f62b582e..d1bfae151d67 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -64,6 +64,7 @@ let
         "ebpf"
         "elasticsearch"
         "fail2ban"
+        "fastcom"
         "fastly"
         "flow"
         "fritz"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fastcom.nix b/nixos/modules/services/monitoring/prometheus/exporters/fastcom.nix
new file mode 100644
index 000000000000..2b9fb52db6d5
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/fastcom.nix
@@ -0,0 +1,54 @@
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
+    mkOption
+    optionalString
+    types
+    ;
+
+  cfg = config.services.prometheus.exporters.fastcom;
+in
+{
+  port = 9877;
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
+        Refresh interval for the Fast.com speedtest. It will cache the results for the given duration.
+      '';
+    };
+  };
+
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = concatStringsSep " " (
+        [
+          "${pkgs.prometheus-fastcom-exporter}/bin/fastcom-exporter"
+          "--bind ${cfg.listenAddress}:${toString cfg.port}"
+          "--refresh.interval ${cfg.refreshInterval}"
+          (optionalString cfg.debug "--debug")
+        ]
+        ++ cfg.extraFlags
+      );
+    };
+  };
+}
