From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/61] nixos/stage-1/network: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:36 +0000
Message-ID: <573038.patch.fb5c9cb316e4@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/fb5c9cb316e48bcf0a6552eacf3e81dacb54d1a6
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-network.nix | 144 ++++---------------
 nixos/modules/system/boot/networkd.nix       |  13 +-
 nixos/modules/system/boot/systemd/initrd.nix |   4 -
 3 files changed, 25 insertions(+), 136 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index 652815a2d6fd..86a0b204e694 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -1,7 +1,6 @@
 {
   config,
   lib,
-  pkgs,
   ...
 }:
 
@@ -11,48 +10,33 @@ let
 
   cfg = config.boot.initrd.network;
 
-  dhcpInterfaces = lib.attrNames (
-    lib.filterAttrs (iface: v: v.useDHCP == true) (config.networking.interfaces or { })
-  );
-  doDhcp = cfg.udhcpc.enable || dhcpInterfaces != [ ];
-  dhcpIfShellExpr =
-    if config.networking.useDHCP || cfg.udhcpc.enable then
-      "$(ls /sys/class/net/ | grep -v ^lo$)"
-    else
-      lib.concatMapStringsSep " " lib.escapeShellArg dhcpInterfaces;
-
-  udhcpcScript = pkgs.writeScript "udhcp-script" ''
-    #! /bin/sh
-    if [ "$1" = bound ]; then
-      ip address add "$ip/$mask" dev "$interface"
-      if [ -n "$mtu" ]; then
-        ip link set mtu "$mtu" dev "$interface"
-      fi
-      if [ -n "$staticroutes" ]; then
-        echo "$staticroutes" \
-          | sed -r "s@(\S+) (\S+)@ ip route add \"\1\" via \"\2\" dev \"$interface\" ; @g" \
-          | sed -r "s@ via \"0\.0\.0\.0\"@@g" \
-          | /bin/sh
-      fi
-      if [ -n "$router" ]; then
-        ip route add "$router" dev "$interface" # just in case if "$router" is not within "$ip/$mask" (e.g. Hetzner Cloud)
-        ip route add default via "$router" dev "$interface"
-      fi
-      if [ -n "$dns" ]; then
-        rm -f /etc/resolv.conf
-        for server in $dns; do
-          echo "nameserver $server" >> /etc/resolv.conf
-        done
-      fi
-    fi
-  '';
-
-  udhcpcArgs = toString cfg.udhcpc.extraArgs;
-
 in
 
 {
 
+  imports = [
+    (mkRemovedOptionModule [
+      "boot"
+      "initrd"
+      "network"
+      "udhcpc"
+      "enable"
+    ] "Scripted stage 1 has been removed.")
+    (mkRemovedOptionModule [
+      "boot"
+      "initrd"
+      "network"
+      "udhcpc"
+      "extraArgs"
+    ] "Scripted stage 1 has been removed.")
+    (mkRemovedOptionModule [
+      "boot"
+      "initrd"
+      "network"
+      "postCommands"
+    ] "Scripted stage 1 has been removed.")
+  ];
+
   options = {
 
     boot.initrd.network.enable = mkOption {
@@ -75,45 +59,11 @@ in
 
     boot.initrd.network.flushBeforeStage2 = mkOption {
       type = types.bool;
-      default = !config.boot.initrd.systemd.enable;
-      defaultText = "!config.boot.initrd.systemd.enable";
+      default = false;
       description = ''
         Whether to clear the configuration of the interfaces that were set up in
         the initrd right before stage 2 takes over. Stage 2 will do the regular network
         configuration based on the NixOS networking options.
-
-        The default is false when systemd is enabled in initrd,
-        because the systemd-networkd documentation suggests it.
-      '';
-    };
-
-    boot.initrd.network.udhcpc.enable = mkOption {
-      default = config.networking.useDHCP && !config.boot.initrd.systemd.enable;
-      defaultText = lib.literalExpression "config.networking.useDHCP";
-      type = types.bool;
-      description = ''
-        Enables the udhcpc service during stage 1 of the boot process. This
-        defaults to {option}`networking.useDHCP`. Therefore, this useful if
-        useDHCP is off but the initramfs should do dhcp.
-      '';
-    };
-
-    boot.initrd.network.udhcpc.extraArgs = mkOption {
-      default = [ ];
-      type = types.listOf types.str;
-      description = ''
-        Additional command-line arguments passed verbatim to
-        udhcpc if {option}`boot.initrd.network.enable` and
-        {option}`boot.initrd.network.udhcpc.enable` are enabled.
-      '';
-    };
-
-    boot.initrd.network.postCommands = mkOption {
-      default = "";
-      type = types.lines;
-      description = ''
-        Shell commands to be executed after stage 1 of the
-        boot has initialised the network.
       '';
     };
 
@@ -123,52 +73,6 @@ in
 
     boot.initrd.kernelModules = [ "af_packet" ];
 
-    boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-      copy_bin_and_libs ${pkgs.klibc}/lib/klibc/bin.static/ipconfig
-    '';
-
-    boot.initrd.preLVMCommands = mkIf (!config.boot.initrd.systemd.enable) (
-      mkBefore (
-        # Search for interface definitions in command line.
-        ''
-          ifaces=""
-          for o in $(cat /proc/cmdline); do
-            case $o in
-              ip=*)
-                ipconfig $o && ifaces="$ifaces $(echo $o | cut -d: -f6)"
-                ;;
-            esac
-          done
-        ''
-
-        # Otherwise, use DHCP.
-        + optionalString doDhcp ''
-          # Bring up all interfaces.
-          for iface in ${dhcpIfShellExpr}; do
-            echo "bringing up network interface $iface..."
-            ip link set dev "$iface" up && ifaces="$ifaces $iface"
-          done
-
-          # Acquire DHCP leases.
-          for iface in ${dhcpIfShellExpr}; do
-            echo "acquiring IP address via DHCP on $iface..."
-            udhcpc --quit --now -i $iface -O staticroutes --script ${udhcpcScript} ${udhcpcArgs}
-          done
-        ''
-
-        + cfg.postCommands
-      )
-    );
-
-    boot.initrd.postMountCommands =
-      mkIf (cfg.flushBeforeStage2 && !config.boot.initrd.systemd.enable)
-        ''
-          for iface in $ifaces; do
-            ip address flush dev "$iface"
-            ip link set dev "$iface" down
-          done
-        '';
-
   };
 
 }
diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 8168f0bf7762..4db3f73133a5 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -4357,18 +4357,7 @@ in
 
   config = mkMerge [
     stage2Config
-    (mkIf config.boot.initrd.systemd.enable {
-      assertions = [
-        {
-          assertion =
-            !config.boot.initrd.network.udhcpc.enable && config.boot.initrd.network.udhcpc.extraArgs == [ ];
-          message = ''
-            systemd stage 1 networking does not support 'boot.initrd.network.udhcpc'. Configure
-            DHCP with 'networking.*' options or with 'boot.initrd.systemd.network' options.
-          '';
-        }
-      ];
-
+    (mkIf config.boot.initrd.enable {
       boot.initrd = stage1Config;
     })
   ];
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index c30acd2cf732..2ec85afc9544 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -507,10 +507,6 @@ in
             [ "postDeviceCommands" ]
             [ "postResumeCommands" ]
             [ "postMountCommands" ]
-            [
-              "network"
-              "postCommands"
-            ]
           ]
           (name: ''
             systemd stage 1 does not support `boot.initrd.${name}`. Instead, create systemd services using the `boot.initrd.systemd.services` options, which has an API matching the stage 2 `systemd.services` options. Refer to `bootup(7)`, specifically the sections on "Bootup in the Initrd" and "System Manager Bootup", for information about when various units happen, and order services accordingly.
