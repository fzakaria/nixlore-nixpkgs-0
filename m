From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/fmd-server: init module
Date: Tue, 18 Aug 2026 15:21:46 +0000
Message-ID: <553969.patch.b737d5f5e79d@nixpkgs.nixlore.dev>
In-Reply-To: <553969@nixpkgs.nixlore.dev>
References: <553969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553969/commits/b737d5f5e79d7164caf1f1bc7682af4a5a7f6350
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/fmd-server.nix  | 101 ++++++++++++++++++
 3 files changed, 104 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/fmd-server.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b606087ef9b4..66a89827cfcd 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -108,6 +108,8 @@
 
 - [bulwark](https://github.com/bulwarkmail/webmail), a modern, self-hosted webmail client for Stalwart Mail Server. Available as [services.bulwark](#opt-services.bulwark.enable).
 
+- [FMD Server](https://fmd-foss.org/docs/fmd-server/overview), a companion for FMD Android to help you locate and remotely control your Android device. Available as [services.fmd-server](#opt-services.fmd-server.enable).
+
 - [Entropy](https://github.com/ergohaven/entropy), a configurator for programmable keyboards and input devices running Vial-QMK/RMK firmware. Available as [programs.entropy](#opt-programs.entropy.enable).
 
 - [Kvrocks](https://kvrocks.apache.org/), a distributed key value NoSQL database compatible with the Redis protocol. Available as [services.kvrocks](#opt-services.kvrocks.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 79d0b3c8ffd1..52cdaeeb58fb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1706,6 +1706,7 @@
   ./services/web-apps/firefly-iii.nix
   ./services/web-apps/flarum.nix
   ./services/web-apps/fluidd.nix
+  ./services/web-apps/fmd-server.nix
   ./services/web-apps/freescout.nix
   ./services/web-apps/freshrss.nix
   ./services/web-apps/froide-govplan.nix
diff --git a/nixos/modules/services/web-apps/fmd-server.nix b/nixos/modules/services/web-apps/fmd-server.nix
new file mode 100644
index 000000000000..8a2a18938536
--- /dev/null
+++ b/nixos/modules/services/web-apps/fmd-server.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  format = pkgs.formats.yaml { };
+  cfg = config.services.fmd-server;
+  settingsFile = format.generate "fmd-server-config.yml" cfg.settings;
+in
+{
+  options.services.fmd-server = {
+    enable = lib.mkEnableOption "FMD server";
+    package = lib.mkPackageOption pkgs "fmd-server" { };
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
+    settings = lib.mkOption {
+      description = ''
+        Configuration for the FMD server.
+
+        See [the documentation](https://fmd-foss.org/docs/fmd-server/installation/configuration)
+        for more information.
+
+        Use {option}`services.fmd-server.environmentFile` to specify secrets.
+      '';
+      default = { };
+      type = format.type;
+    };
+    databaseDir = lib.mkOption {
+      description = ''
+        Path to a directory where the database should be stored.
+      '';
+      default = "/var/lib/fmd-server/db/";
+      type = lib.types.str;
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    systemd.services.fmd-server = {
+      description = "FMD Server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} serve --config ${settingsFile} --db-dir ${cfg.databaseDir}";
+        Restart = "always";
+        DynamicUser = true;
+        RuntimeDirectory = "fmd-server";
+        RuntimeDirectoryMode = "0770";
+        StateDirectory = "fmd-server";
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != "") cfg.environmentFile;
+        # Hardening
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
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
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        PrivateTmp = true;
+        ProcSubset = "pid";
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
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
