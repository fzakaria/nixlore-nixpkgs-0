From: "Curtis Jiang" <jqqqqqqqqqq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xray-exporter: init at 0.1.9
Date: Sun, 11 Jan 2026 06:16:46 +0000
Message-ID: <478936.patch.f6d0e691e5b6@nixpkgs.nixlore.dev>
In-Reply-To: <478936@nixpkgs.nixlore.dev>
References: <478936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478936/commits/f6d0e691e5b657a7890a4f9dd01484c449c1a037
X-GitHub-Login: jqqqqqqqqqq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Curtis Jiang <jqqqqqqqqqq@gmail.com>
---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../monitoring/prometheus/exporters/xray.nix  | 52 +++++++++++++++++++
 nixos/tests/prometheus-exporters.nix          | 13 +++++
 .../pr/prometheus-xray-exporter/package.nix   | 27 ++++++++++
 4 files changed, 93 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/xray.nix
 create mode 100644 pkgs/by-name/pr/prometheus-xray-exporter/package.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 6898c8107be6..a7356f64ec35 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -134,6 +134,7 @@ let
         "v2ray"
         "varnish"
         "wireguard"
+        "xray"
         "zfs"
       ]
       (
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/xray.nix b/nixos/modules/services/monitoring/prometheus/exporters/xray.nix
new file mode 100644
index 000000000000..0d575d1bfee2
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/xray.nix
@@ -0,0 +1,52 @@
+{
+  config,
+  lib,
+  pkgs,
+  options,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.xray;
+  inherit (lib) mkOption types concatStringsSep;
+in
+{
+  port = 9550;
+  extraOpts = {
+    xrayEndpoint = mkOption {
+      type = types.str;
+      default = "127.0.0.1:8080";
+      description = ''
+        Xray API endpoint.
+      '';
+    };
+    logPath = mkOption {
+      type = types.str;
+      default = "/var/log/xray/access.log";
+      description = ''
+        Path to Xray access log file.
+      '';
+    };
+    logTimeWindow = mkOption {
+      type = types.nullOr types.int;
+      default = null;
+      description = ''
+        Time window in minutes for user metrics.
+      '';
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = ''
+        ${pkgs.prometheus-xray-exporter}/bin/xray-exporter \
+          --xray-endpoint ${cfg.xrayEndpoint} \
+          --listen ${cfg.listenAddress}:${toString cfg.port} \
+          --log-path "${cfg.logPath}" \
+          ${
+            lib.optionalString (cfg.logTimeWindow != null) "--log-time-window ${toString cfg.logTimeWindow}"
+          } \
+          ${concatStringsSep " \\\n  " cfg.extraFlags}
+      '';
+    };
+  };
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 7d917e3bbc32..3c57b243bfb8 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -2098,6 +2098,19 @@ let
           wait_until_succeeds("curl -f localhost:9134/metrics | grep 'zfs_scrape_collector_success{.*} 1'")
         '';
       };
+
+    xray =
+      { ... }:
+      {
+        exporterConfig = {
+          enable = true;
+        };
+        exporterTest = ''
+          wait_for_unit("prometheus-xray-exporter.service")
+          wait_for_open_port(9550)
+          succeed("curl -sSf http://localhost:9550/metrics | grep 'go_info'")
+        '';
+      };
   };
 in
 lib.mapAttrs (
diff --git a/pkgs/by-name/pr/prometheus-xray-exporter/package.nix b/pkgs/by-name/pr/prometheus-xray-exporter/package.nix
new file mode 100644
index 000000000000..478e0c2cee7d
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-xray-exporter/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "xray-exporter";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "compassvpn";
+    repo = "xray-exporter";
+    rev = "v${version}";
+    hash = "sha256-Gk+8ie18FR05b8ynZezPjo9/U6L0vcdOgqcq1ze2v48=";
+  };
+
+  vendorHash = "sha256-W+iPYQBs+rAry0yKRoF4Htc8GCfh1iXhbD//KLl8Hlk=";
+
+  meta = with lib; {
+    description = "Prometheus exporter for Xray daemon";
+    homepage = "https://github.com/compassvpn/xray-exporter";
+    license = licenses.mit;
+    maintainers = [ ];
+    mainProgram = "xray-exporter";
+  };
+}
