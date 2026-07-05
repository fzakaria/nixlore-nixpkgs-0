From: "david" <david@yoctobyte.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/esphome-device-builder: init
Date: Sun, 05 Jul 2026 15:34:42 +0000
Message-ID: <538707.patch.ea8a843ee329@nixpkgs.nixlore.dev>
In-Reply-To: <538707@nixpkgs.nixlore.dev>
References: <538707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538707/commits/ea8a843ee3293ab9f3dc05f9844f5e3a911b5615
X-GitHub-Login: DavidvtWout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../esphome-device-builder.nix                | 111 ++++++++++++++++++
 3 files changed, 114 insertions(+)
 create mode 100644 nixos/modules/services/home-automation/esphome-device-builder.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 01507338ec5f..4f7684a28e82 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -34,6 +34,8 @@
 
 - [Unpackerr](https://unpackerr.zip), extracts downloads for Radarr, Sonarr, Lidarr, Readarr, and/or a Watch folder. Available as [services.unpackerr](#opt-services.unpackerr.enable).
 
+- [ESPHome Device Builder](https://esphome.io/), a web-based dashboard for building and managing ESPHome device configurations. Available as [services.esphome-device-builder](#opt-services.esphome-device-builder.enable).
+
 - [Matrix Authentication Service](https://github.com/element-hq/matrix-authentication-service) is an OAuth2.0 and OpenID Connect provider for Matrix homeservers (such as Synapse). It replaces standard password authentication with modern OpenID Connect flows, and can delegate authentication to upstream OIDC providers. Available as [services.matrix-authentication-service](#opt-services.matrix-authentication-service.enable).
 
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5c360229753f..037fb81b81a8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -729,6 +729,7 @@
   ./services/hardware/vdr.nix
   ./services/home-automation/deye-dummycloud.nix
   ./services/home-automation/ebusd.nix
+  ./services/home-automation/esphome-device-builder.nix
   ./services/home-automation/esphome.nix
   ./services/home-automation/evcc.nix
   ./services/home-automation/govee2mqtt.nix
diff --git a/nixos/modules/services/home-automation/esphome-device-builder.nix b/nixos/modules/services/home-automation/esphome-device-builder.nix
new file mode 100644
index 000000000000..5d21f4bffe02
--- /dev/null
+++ b/nixos/modules/services/home-automation/esphome-device-builder.nix
@@ -0,0 +1,111 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.esphome-device-builder;
+
+  stateDir = "/var/lib/esphome-device-builder";
+in
+{
+  meta.maintainers = with lib.maintainers; [ DavidvtWout ];
+
+  options.services.esphome-device-builder = with lib; {
+    enable = mkEnableOption "esphome device builder dashboard";
+
+    package = mkPackageOption pkgs "esphome-device-builder" { };
+
+    esphome-package = mkPackageOption pkgs "esphome" { };
+
+    address = mkOption {
+      type = types.str;
+      default = "localhost";
+      description = "esphome device builder dashboard address";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 6052;
+      description = "esphome device builder dashboard port";
+    };
+
+    openFirewall = mkOption {
+      default = false;
+      type = types.bool;
+      description = "Whether to open the firewall for the specified port.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+
+    users.users.esphome-device-builder = {
+      isSystemUser = true;
+      home = stateDir;
+      createHome = true;
+      group = "esphome-device-builder";
+    };
+
+    users.groups.esphome-device-builder = { };
+
+    systemd.services.esphome-device-builder = {
+      description = "ESPHome device builder dashboard";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = [
+        cfg.package
+        cfg.esphome-package
+      ];
+
+      environment.PYTHONPATH = cfg.package.pythonPath;
+
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/esphome-device-builder --host ${cfg.address} --port ${toString cfg.port}";
+        User = "esphome-device-builder";
+        Group = "esphome-device-builder";
+        WorkingDirectory = stateDir;
+        Restart = "on-failure";
+        ReadWritePaths = [ stateDir ];
+        ExecPaths = [ stateDir ];
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        DevicePolicy = "closed";
+        SupplementaryGroups = [ "dialout" ];
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = false; # breaks bwrap
+        ProtectKernelLogs = false; # breaks bwrap
+        ProtectKernelModules = true;
+        ProtectKernelTunables = false; # breaks bwrap
+        ProtectProc = "invisible";
+        ProcSubset = "all"; # Using "pid" breaks bwrap
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = false; # Required by platformio for chroot
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "@mount" # Required by platformio for chroot
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+}
