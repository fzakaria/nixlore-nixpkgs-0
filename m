From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bulwark-webmail: init module
Date: Thu, 20 Aug 2026 13:16:50 +0000
Message-ID: <554698.patch.ddd30d4054dd@nixpkgs.nixlore.dev>
In-Reply-To: <554698@nixpkgs.nixlore.dev>
References: <554698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554698/commits/ddd30d4054dd059f0266a9c4571c03dec8aadbe7
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/bulwark-webmail.nix     | 119 ++++++++++++++++++
 3 files changed, 122 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/bulwark-webmail.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 5ea5ba0f18d3..4f7a36e534a3 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -100,6 +100,8 @@
 
 - [kvrocks_exporter](https://github.com/RocksLabs/kvrocks_exporter), a Prometheus exporter for Kvrocks metrics. Available as [services.prometheus.exporters.kvrocks](#opt-services.prometheus.exporters.kvrocks.enable).
 
+- [Bulwark Webmail](https://bulwarkmail.org/), a JMAP webmail client for the Stalwart mail server. Available as [services.bulwark-webmail](#opt-services.bulwark-webmail.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2f989934e0e9..1cd20d300e9f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1659,6 +1659,7 @@
   ./services/web-apps/bluemap.nix
   ./services/web-apps/bluesky-pds.nix
   ./services/web-apps/bookstack.nix
+  ./services/web-apps/bulwark-webmail.nix
   ./services/web-apps/c2fmzq-server.nix
   ./services/web-apps/calibre-web.nix
   ./services/web-apps/castopod.nix
diff --git a/nixos/modules/services/web-apps/bulwark-webmail.nix b/nixos/modules/services/web-apps/bulwark-webmail.nix
new file mode 100644
index 000000000000..ac56f4e9d914
--- /dev/null
+++ b/nixos/modules/services/web-apps/bulwark-webmail.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.services.bulwark-webmail;
+  dataDir = "/var/lib/bulwark-webmail";
+in
+{
+  options.services.bulwark-webmail = {
+    enable = lib.mkEnableOption "Bulwark Webmail";
+    package = lib.mkPackageOption pkgs "bulwark-webmail" { };
+    environmentFile = lib.mkOption {
+      description = ''
+        Path to a file containing environment variables.
+
+        Use this option to pass secrets.
+      '';
+      default = "";
+      type = lib.types.oneOf [
+        lib.types.path
+        lib.types.str
+      ];
+    };
+    environment = lib.mkOption {
+      description = ''
+        Configuration for Bulwark Webmail.
+
+        See [the envfile example](https://github.com/bulwarkmail/webmail/blob/main/.env.example)
+        for possible variables.
+
+        Use {option}`services.bulwark-webmail.environmentFile` to specify secrets.
+      '';
+      default = { };
+      type = lib.types.attrsOf lib.types.str;
+    };
+    dataDir = lib.mkOption {
+      description = ''
+        Path to the directory where the data should be stored.
+      '';
+      default = dataDir;
+      type = lib.types.str;
+    };
+
+  };
+  config = lib.mkIf cfg.enable {
+    systemd.services.bulwark-webmail = {
+      description = "Bulwark Webmail";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = {
+        NODE_ENV = "production";
+        BULWARK_TELEMETRY = "off";
+        BULWARK_UPDATE_CHECK = "off";
+        ADMIN_CONFIG_DIR = "${cfg.dataDir}/admin";
+        ADMIN_STATE_DIR = "${cfg.dataDir}/admin-state";
+        SETTINGS_DATA_DIR = "${cfg.dataDir}/settings";
+        TELEMETRY_DATA_DIR = "${cfg.dataDir}/telemetry";
+        VERSION_CHECK_DATA_DIR = "${cfg.dataDir}/version-check";
+      }
+      // cfg.environment;
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package}";
+        Restart = "always";
+        DynamicUser = true;
+        StateDirectory = lib.mkIf (cfg.dataDir == dataDir) "bulwark-webmail";
+        WorkingDirectory = lib.mkIf (cfg.dataDir == dataDir) "%S/bulwark-webmail";
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != "") cfg.environmentFile;
+        # Hardening
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RemoveIPC = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        CapabilityBoundingSet = "";
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+        PrivateTmp = true;
+        ProcSubset = "pid";
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "~@clock"
+          "~@cpu-emulation"
+          "~@debug"
+          "~@module"
+          "~@mount"
+          "~@obsolete"
+          "~@privileged"
+          "~@raw-io"
+          "~@reboot"
+          "~@resources"
+          "~@swap"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    ungeskriptet
+  ];
+}
