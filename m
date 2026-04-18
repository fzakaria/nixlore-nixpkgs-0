From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-rtorrent-exporter: add module
Date: Sat, 18 Apr 2026 06:02:32 +0000
Message-ID: <511086.patch.12f3c8db538f@nixpkgs.nixlore.dev>
In-Reply-To: <511086@nixpkgs.nixlore.dev>
References: <511086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511086/commits/12f3c8db538fc62be9d4a33219a20b347feab711
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/rtorrent.nix         | 57 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/rtorrent.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index a6317a032235..ad1957890f46 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -117,6 +117,7 @@ let
         "redis"
         "restic"
         "rtl_433"
+        "rtorrent"
         "sabnzbd"
         "scaphandre"
         "script"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/rtorrent.nix b/nixos/modules/services/monitoring/prometheus/exporters/rtorrent.nix
new file mode 100644
index 000000000000..3f3d5528af64
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/rtorrent.nix
@@ -0,0 +1,57 @@
+{
+  config,
+  lib,
+  pkgs,
+  options,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.rtorrent;
+  inherit (lib)
+    mkOption
+    types
+    concatStringsSep
+    optionalString
+    ;
+in
+{
+  port = 9135;
+  extraOpts = {
+    rtorrentAddr = mkOption {
+      type = types.str;
+      example = "http://localhost:8080";
+      description = ''
+        HTTP(S) URL of the rTorrent XML-RPC endpoint.
+        rTorrent exposes SCGI natively, so this should point to a
+        reverse proxy (e.g. nginx) that translates HTTP to SCGI.
+      '';
+    };
+    trackersEnabled = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to enable tracker information collection.
+      '';
+    };
+    insecure = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to skip TLS certificate verification when connecting to rTorrent.
+      '';
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = ''
+        ${pkgs.prometheus-rtorrent-exporter}/bin/rtorrent-exporter \
+          --rtorrent.addr ${cfg.rtorrentAddr} \
+          --telemetry.addr ${cfg.listenAddress}:${toString cfg.port} \
+          ${optionalString cfg.trackersEnabled "--rtorrent.trackers.enabled"} \
+          ${optionalString cfg.insecure "--rtorrent.insecure"} \
+          ${concatStringsSep " \\\n  " cfg.extraFlags}
+      '';
+    };
+  };
+}
