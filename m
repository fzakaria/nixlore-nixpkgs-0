From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/odhcpd: init
Date: Wed, 11 Nov 2026 04:34:42 +0000
Message-ID: <586551.patch.71926f50fd5c@nixpkgs.nixlore.dev>
In-Reply-To: <586551@nixpkgs.nixlore.dev>
References: <586551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586551/commits/71926f50fd5c4bcd1a2628bf22e91102d9061225
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/odhcpd.nix  | 199 ++++++++++++++++++
 3 files changed, 202 insertions(+)
 create mode 100644 nixos/modules/services/networking/odhcpd.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3ee81b208b7c..1365c85156bf 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -195,6 +195,8 @@
 
 - [Krill](https://nlnetlabs.nl/projects/krill/about), RPKI CA and Publication Server written in Rust. Available as [services.krill](#opt-services.krill.enable).
 
+- [odhcpd](https://openwrt.org/docs/techref/odhcpd), OpenWrt's DHCP, DHCPv6 and router advertisement server. Available as [services.odhcpd](#opt-services.odhcpd.enable).
+
 - [vellum](https://github.com/greyxp1/vellum) is a live screen annotation overlay for Wayland. Available as [services.vellum](#opt-services.vellum.enable).
 
 - [iocaine](https://git.madhouse-project.org/iocaine/iocaine) is a defense mechanism against unwanted scrapers. Available as [services.iocaine](#opt-services.iocaine.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f8cd9a19b488..a37184be212c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1402,6 +1402,7 @@
   ./services/networking/nullidentdmod.nix
   ./services/networking/nylon.nix
   ./services/networking/ocserv.nix
+  ./services/networking/odhcpd.nix
   ./services/networking/ofono.nix
   ./services/networking/oidentd.nix
   ./services/networking/oink.nix
diff --git a/nixos/modules/services/networking/odhcpd.nix b/nixos/modules/services/networking/odhcpd.nix
new file mode 100644
index 000000000000..eb4b94e7370a
--- /dev/null
+++ b/nixos/modules/services/networking/odhcpd.nix
@@ -0,0 +1,199 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.odhcpd;
+
+  uciFormat = {
+    type =
+      let
+        atom = lib.types.oneOf [
+          lib.types.bool
+          lib.types.int
+          lib.types.path
+          lib.types.str
+        ];
+      in
+      lib.types.attrsOf (
+        lib.types.attrsOf (lib.types.attrsOf (lib.types.either atom (lib.types.listOf atom)))
+      )
+      // {
+        description = "UCI configuration (section type, then section name, then options)";
+      };
+
+    generate =
+      name: value:
+      let
+        quote =
+          v:
+          lib.escapeShellArg (
+            if lib.isBool v then
+              (if v then "1" else "0")
+            else if lib.isPath v then
+              "${v}"
+            else
+              toString v
+          );
+        mkKeyValue =
+          k: v:
+          if lib.isList v then
+            lib.concatMapStringsSep "\n\t" (x: "list ${k} ${quote x}") v
+          else
+            "option ${k} ${quote v}";
+        toBody =
+          options:
+          lib.generators.toKeyValue {
+            inherit mkKeyValue;
+            indent = "\t";
+          } (lib.filterAttrs (_: v: v != [ ]) options);
+        mkSection =
+          type: sectionName: options:
+          "config ${type} ${quote sectionName}\n${toBody options}";
+      in
+      pkgs.writeText name (
+        lib.concatStringsSep "\n" (
+          lib.concatLists (lib.mapAttrsToList (type: lib.mapAttrsToList (mkSection type)) value)
+        )
+      );
+  };
+
+  configDir = pkgs.linkFarm "odhcpd-config" { dhcp = uciFormat.generate "odhcpd-dhcp" cfg.settings; };
+
+  # odhcpd ignores a section unless one of these is enabled.
+  serves =
+    section:
+    lib.any (mode: (section.${mode} or "disabled") != "disabled") [
+      "ra"
+      "dhcpv4"
+      "dhcpv6"
+      "ndp"
+    ];
+
+  interfaces = lib.unique (
+    lib.mapAttrsToList (_: section: section.ifname or section.networkid) (
+      lib.filterAttrs (_: section: (section ? ifname || section ? networkid) && serves section) (
+        cfg.settings.dhcp or { }
+      )
+    )
+  );
+in
+{
+  options.services.odhcpd = {
+    enable = lib.mkEnableOption "odhcpd, the OpenWrt DHCP, DHCPv6 and router advertisement server";
+
+    package = lib.mkPackageOption pkgs "odhcpd" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open UDP ports 67 (DHCPv4) and 547 (DHCPv6) in the firewall,
+        on the interfaces named by the `ifname` (or `networkid`) of each `dhcp` section.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule { freeformType = uciFormat.type; };
+      default = { };
+      example = {
+        dhcp.lan = {
+          ifname = "br0";
+          ra = "server";
+          dhcpv4 = "disabled";
+          dhcpv6 = "disabled";
+          ra_flags = [ "none" ];
+          dns = [ "fd00::53" ];
+        };
+      };
+      description = ''
+        odhcpd configuration, written to the {file}`dhcp` file in UCI format.
+        See <https://github.com/openwrt/odhcpd#configuration> for the available options.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.odhcpd.settings.odhcpd.odhcpd.piodir = lib.mkDefault "/var/lib/odhcpd";
+
+    networking.firewall.interfaces = lib.mkIf cfg.openFirewall (
+      lib.genAttrs interfaces (_: {
+        allowedUDPPorts = [
+          67
+          547
+        ];
+      })
+    );
+
+    systemd.services = {
+      odhcpd = {
+        description = "odhcpd DHCP, DHCPv6 and router advertisement server";
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network.target" ];
+
+        serviceConfig = {
+          ExecStart = "${lib.getExe cfg.package} -c ${configDir} -f";
+          ExecReload = "${lib.getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
+          Restart = "on-failure";
+          RestartForceExitStatus = "SIGHUP";
+
+          DynamicUser = true;
+          StateDirectory = "odhcpd";
+          AmbientCapabilities = [
+            "CAP_NET_ADMIN"
+            "CAP_NET_BIND_SERVICE"
+            "CAP_NET_RAW"
+          ];
+          CapabilityBoundingSet = [
+            "CAP_NET_ADMIN"
+            "CAP_NET_BIND_SERVICE"
+            "CAP_NET_RAW"
+          ];
+
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          PrivateDevices = true;
+          PrivateTmp = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+            "AF_PACKET"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [ "@system-service" ];
+        };
+      };
+    }
+    // lib.listToAttrs (
+      map (
+        iface:
+        lib.nameValuePair "odhcpd-reload-${utils.escapeSystemdPath iface}" {
+          description = "Reload odhcpd when ${iface} appears";
+          wantedBy = [ "sys-subsystem-net-devices-${utils.escapeSystemdPath iface}.device" ];
+          serviceConfig = {
+            Type = "oneshot";
+            ExecStart = "${config.systemd.package}/bin/systemctl try-reload-or-restart odhcpd.service";
+          };
+        }
+      ) interfaces
+    );
+  };
+
+  meta.maintainers = with lib.maintainers; [ savyajha ];
+}
