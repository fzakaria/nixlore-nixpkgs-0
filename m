From: "xiaodong.jia" <xiaodong.jia@bytedance.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-exporters: add zfs-siebenmann exporter
Date: Tue, 28 Apr 2026 13:40:30 +0000
Message-ID: <514423.patch.c81f00020376@nixpkgs.nixlore.dev>
In-Reply-To: <514423@nixpkgs.nixlore.dev>
References: <514423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514423/commits/c81f00020376fbbb40fc723e0f393363b9ee0b82
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces the NixOS module for the Siebenmann ZFS Prometheus exporter.
Exposes depth, fullPath, and pools options matching the exporter's CLI flags.
---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/zfs-siebenmann.nix   | 64 +++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/zfs-siebenmann.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 18a1e30d31fe..26f3be622988 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -131,6 +131,7 @@ let
         "v2ray"
         "varnish"
         "wireguard"
+        "zfs-siebenmann"
         "zfs"
       ]
       (
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/zfs-siebenmann.nix b/nixos/modules/services/monitoring/prometheus/exporters/zfs-siebenmann.nix
new file mode 100644
index 000000000000..54c9aeaaedbe
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/zfs-siebenmann.nix
@@ -0,0 +1,64 @@
+{
+  config,
+  lib,
+  pkgs,
+  options,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.zfs-siebenmann;
+  inherit (lib)
+    mkOption
+    types
+    concatStringsSep
+    optionalString
+    ;
+in
+{
+  port = 9700;
+
+  extraOpts = {
+    pools = mkOption {
+      type = with types; listOf str;
+      default = [ ];
+      description = ''
+        Name of the pool(s) to collect, repeat for multiple pools (default: all pools).
+      '';
+    };
+
+    depth = mkOption {
+      type = types.int;
+      default = 1;
+      description = ''
+        Depth of the vdev tree to report on.
+        0 is the pool, 1 is top level vdevs, 2 is devices too.
+      '';
+    };
+
+    fullPath = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Report the full path of disks.
+      '';
+    };
+  };
+
+  serviceOpts = {
+    # needs zpool
+    path = [ config.boot.zfs.package ];
+    serviceConfig = {
+      ExecStart = ''
+        ${pkgs.prometheus-siebenmann-zfs-exporter}/bin/zfs_exporter \
+          --listen-addr ${cfg.listenAddress}:${toString cfg.port} \
+          --depth ${toString cfg.depth} \
+          ${optionalString cfg.fullPath "--fullpath"} \
+          ${concatStringsSep " " (map (p: "--pool=${p}") cfg.pools)} \
+          ${concatStringsSep " \\\n  " cfg.extraFlags}
+      '';
+      ProtectClock = false;
+      PrivateDevices = false;
+    };
+  };
+}
