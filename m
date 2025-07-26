From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-opnsense-exporter: init nixos module integration
Date: Sat, 26 Jul 2025 07:22:14 +0000
Message-ID: <428537.patch.052a60cda4d1@nixpkgs.nixlore.dev>
In-Reply-To: <428537@nixpkgs.nixlore.dev>
References: <428537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428537/commits/052a60cda4d191e89fe2fcafd75c3d7b464dcebe
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |   1 +
 .../prometheus/exporters/opnsense.nix         | 117 ++++++++++++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/opnsense.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 28144b6267c2..fd36b2e28689 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -100,6 +100,7 @@ let
         "node-cert"
         "nut"
         "nvidia-gpu"
+        "opnsense"
         "pgbouncer"
         "php-fpm"
         "pihole"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/opnsense.nix b/nixos/modules/services/monitoring/prometheus/exporters/opnsense.nix
new file mode 100644
index 000000000000..7f636cb7446f
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/opnsense.nix
@@ -0,0 +1,117 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.prometheus.exporters.opnsense;
+  inherit (lib)
+    mkOption
+    types
+    optionalString
+    concatStringsSep
+    concatMapStringsSep
+    ;
+in
+{
+  port = 9144;
+  extraOpts = {
+    opnsenseServerAddress = mkOption {
+      type = types.str;
+      default = "192.168.1.1";
+      example = "192.168.100.254";
+      description = ''
+        Opnsense IP address of the opnsense appliance.
+        Defaults to 192.168.1.1
+      '';
+    };
+    opnsenseServerProtocol = mkOption {
+      type = types.enum [
+        "http"
+        "https"
+      ];
+      default = "https";
+      example = "http";
+      description = ''
+        Opnsense metrics scraper protocol to use.
+        Defaults to https.
+      '';
+    };
+    apiKeyFile = mkOption {
+      type = types.nullOr types.path;
+      description = ''
+        File containing the api key.
+      '';
+    };
+    apiSecretFile = mkOption {
+      type = types.nullOr types.path;
+      description = ''
+        File containing the api secret.
+      '';
+    };
+    user = mkOption {
+      type = types.str;
+      default = "opnsense";
+      description = ''
+        User name under which the opensense exporter shall be run.
+      '';
+    };
+    group = mkOption {
+      type = types.str;
+      default = "opnsense";
+      description = ''
+        Group under which the opnsense exporter shall be run.
+      '';
+    };
+    enabledExporter = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "disable-openvpn" ];
+      description = ''
+        Collectors to enable or disable.
+        All collectors are enabled by default.
+      '';
+    };
+    disabledExporter = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "disable-openvpn" ];
+      description = ''
+        Collectors to enable or disable.
+        All collectors are enabled by default.
+      '';
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+      CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+      LoadCredential = [
+        "${optionalString (cfg.apiKeyFile != null) "opnsense.api-key=${cfg.apiKeyFile}"}"
+        "${optionalString (cfg.apiSecretFile != null) "opnsense.api-secret=${cfg.apiSecretFile}"}"
+      ];
+      MemoryDenyWriteExecute = true;
+      NoNewPrivileges = true;
+      ProtectClock = true;
+      ProtectSystem = "strict";
+      Restart = "on-failure";
+      RestrictAddressFamilies = [
+        "AF_INET"
+        "AF_INET6"
+        "AF_UNIX"
+      ];
+      RestrictNamespaces = true;
+      RestrictRealtime = true;
+      ExecStart = ''
+        ${lib.getExe pkgs.prometheus-opnsense-exporter} \
+          ${concatMapStringsSep " " (x: "--exporter." + x) cfg.enabledExporter} \
+          ${concatMapStringsSep " " (x: "--no-exporter." + x) cfg.disabledExporter} \
+          --opnsense.address ${cfg.opnsenseServerAddress} \
+          --opnsense.protocol ${cfg.opnsenseServerProtocol} \
+          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+          ${concatStringsSep " " cfg.extraFlags}
+      '';
+    };
+  };
+}
