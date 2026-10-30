From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/prometheus-exporters/ipmi: add in-band access
Date: Fri, 30 Oct 2026 01:57:53 +0000
Message-ID: <580774.patch.ae18a483aec8@nixpkgs.nixlore.dev>
In-Reply-To: <580774@nixpkgs.nixlore.dev>
References: <580774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580774/commits/ae18a483aec8bc6b448a87e04e320ee3b3bcdea8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use inBandDevices to grant access and wait for udev readiness.

Assisted-by: GPT-6.1-Sol medium
---
 .../monitoring/prometheus/exporters.nix       | 19 ++++++++++++----
 .../monitoring/prometheus/exporters/ipmi.nix  | 22 +++++++++++++++++++
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 60322a3f6b70..f3966ecdd31c 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -321,6 +321,7 @@ let
     }:
     let
       enableDynamicUser = serviceOpts.serviceConfig.DynamicUser or true;
+      enableInBandIpmi = name == "ipmi" && conf.inBandDevices != [ ];
       nftables = config.networking.nftables.enable;
     in
     mkIf conf.enable {
@@ -338,13 +339,23 @@ let
         (mkIf (conf.group == "${name}-exporter" && !enableDynamicUser) {
           "${name}-exporter" = { };
         })
+        (mkIf enableInBandIpmi {
+          ipmi-exporter-access = { };
+        })
         (mkIf (name == "smartctl") {
           "smartctl-exporter-access" = { };
         })
       ];
-      services.udev.extraRules = mkIf (name == "smartctl") ''
-        ACTION=="add", SUBSYSTEM=="nvme", KERNEL=="nvme[0-9]*", RUN+="${pkgs.acl}/bin/setfacl -m g:smartctl-exporter-access:rw /dev/$kernel"
-      '';
+      services.udev.extraRules = mkMerge [
+        (mkIf enableInBandIpmi (
+          lib.concatMapStringsSep "\n" (device: ''
+            ACTION=="add", SUBSYSTEM=="ipmi", ENV{DEVNAME}=="${device}", GROUP="ipmi-exporter-access", MODE="0660", TAG+="systemd"
+          '') conf.inBandDevices
+        ))
+        (mkIf (name == "smartctl") ''
+          ACTION=="add", SUBSYSTEM=="nvme", KERNEL=="nvme[0-9]*", RUN+="${pkgs.acl}/bin/setfacl -m g:smartctl-exporter-access:rw /dev/$kernel"
+        '')
+      ];
       networking.firewall.extraCommands = mkIf (conf.openFirewall && !nftables) (concatStrings [
         "ip46tables -A nixos-fw ${conf.firewallFilter} "
         "-m comment --comment ${name}-exporter -j nixos-fw-accept"
@@ -362,7 +373,7 @@ let
           serviceConfig.Group = conf.group;
           # Hardening
           serviceConfig.CapabilityBoundingSet = mkDefault [ "" ];
-          serviceConfig.DeviceAllow = [ "" ];
+          serviceConfig.DeviceAllow = mkIf (!enableInBandIpmi) [ "" ];
           serviceConfig.LockPersonality = true;
           serviceConfig.MemoryDenyWriteExecute = true;
           serviceConfig.NoNewPrivileges = true;
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix b/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
index 57ee1e9b2a21..e315864bbc4b 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
@@ -3,12 +3,15 @@
   lib,
   pkgs,
   options,
+  utils,
   ...
 }:
 
 let
   logPrefix = "services.prometheus.exporter.ipmi";
   cfg = config.services.prometheus.exporters.ipmi;
+  enableInBand = cfg.inBandDevices != [ ];
+  deviceUnits = map (device: "${utils.escapeSystemdPath device}.device") cfg.inBandDevices;
   inherit (lib)
     mkOption
     types
@@ -21,6 +24,17 @@ in
   port = 9290;
 
   extraOpts = {
+    inBandDevices = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "/dev/ipmi0" ];
+      description = ''
+        Paths to local IPMI devices the exporter may access. The service
+        waits for every listed device to become ready before starting.
+        Configure which devices to query separately in {option}`configFile`.
+      '';
+    };
+
     configFile = mkOption {
       type = types.nullOr types.path;
       default = null;
@@ -38,6 +52,11 @@ in
     };
   };
 
+  # Device units become ready after udev has applied their access permissions.
+  serviceOpts.after = deviceUnits ++ optionals enableInBand [ "modprobe@ipmi_devintf.service" ];
+  serviceOpts.requires = deviceUnits;
+  serviceOpts.wants = optionals enableInBand [ "modprobe@ipmi_devintf.service" ];
+
   serviceOpts.serviceConfig = {
     ExecStart =
       with cfg;
@@ -56,10 +75,13 @@ in
       );
 
     ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+    DeviceAllow = lib.mkIf enableInBand (map (device: "${device} rw") cfg.inBandDevices);
+    PrivateDevices = lib.mkIf enableInBand false;
     RestrictAddressFamilies = [
       "AF_INET"
       "AF_INET6"
       "AF_UNIX"
     ];
+    SupplementaryGroups = lib.mkIf enableInBand [ "ipmi-exporter-access" ];
   };
 }
