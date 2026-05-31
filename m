From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/hardware.fw-fanctrl: add keepDefaultStrategies
Date: Sun, 31 May 2026 12:11:45 +0000
Message-ID: <526318.patch.56210cbf1711@nixpkgs.nixlore.dev>
In-Reply-To: <526318@nixpkgs.nixlore.dev>
References: <526318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526318/commits/56210cbf1711f5e33aaed440cde29106b1abf320
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/fw-fanctrl.nix | 118 +++++++++++++++++---------
 1 file changed, 77 insertions(+), 41 deletions(-)

diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
index 01df7ae3fb5f..6f5b98b41f93 100644
--- a/nixos/modules/hardware/fw-fanctrl.nix
+++ b/nixos/modules/hardware/fw-fanctrl.nix
@@ -5,83 +5,106 @@
   ...
 }:
 let
+  inherit (lib) types mkOption;
+
   configFormat = pkgs.formats.json { };
   cfg = config.hardware.fw-fanctrl;
+
+  userConfig = settingsFormat.generate "user.json" cfg.settings;
+  finalConfig =
+    if cfg.keepDefaultStrategies then
+      pkgs.runCommand "config.json" { } ''
+        ${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${cfg.package}/share/fw-fanctrl/config.json ${userConfig} >$out
+      ''
+    else
+      userConfig;
+  fw-fanctrl =
+    if cfg.frameworkToolPackage == pkgs.framework-tool then
+      cfg.package
+    else
+      cfg.package.override { inherit (cfg) frameworkToolPackage; };
 in
 {
   options.hardware.fw-fanctrl = {
     enable = lib.mkEnableOption "the fw-fanctrl systemd service and install the needed packages";
 
     package = lib.mkPackageOption pkgs "fw-fanctrl" { };
+    frameworkToolPackage = lib.mkPackageOption pkgs "framework-tool" { };
 
-    ectoolPackage = lib.mkPackageOption pkgs "fw-ectool" { };
-
-    disableBatteryTempCheck = lib.mkOption {
-      type = lib.types.bool;
+    disableBatteryTempCheck = mkOption {
+      type = types.bool;
       default = false;
       description = ''
         Disable checking battery temperature sensor
       '';
     };
 
-    config = lib.mkOption {
+    keepDefaultStrategies = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Keep the default strategies of the fw-fanctrl package.
+        Set this to false if you only want to see your own strategies defined with `hardware.fw-fanctrl.config.strategies`
+      '';
+    };
+
+    config = mkOption {
       default = { };
       description = ''
         Additional config entries for the fw-fanctrl service (documentation: <https://github.com/TamtamHero/fw-fanctrl/blob/main/doc/configuration.md>)
       '';
-      type = lib.types.submodule {
-        freeformType = lib.types.attrsOf configFormat.type;
+      type = types.submodule {
+        freeformType = types.attrsOf configFormat.type;
         options = {
-          defaultStrategy = lib.mkOption {
-            type = lib.types.str;
+          defaultStrategy = mkOption {
+            type = types.str;
             default = "lazy";
             description = "Default strategy to use";
           };
 
-          strategyOnDischarging = lib.mkOption {
-            type = lib.types.str;
+          strategyOnDischarging = mkOption {
+            type = types.str;
             default = "";
             description = "Default strategy on discharging";
           };
 
-          strategies = lib.mkOption {
+          strategies = mkOption {
             default = { };
             description = ''
               Additional strategies which can be used by fw-fanctrl
             '';
-            type = lib.types.attrsOf (
-              lib.types.submodule {
+            type = types.attrsOf (
+              types.submodule {
                 options = {
-                  fanSpeedUpdateFrequency = lib.mkOption {
-                    type = lib.types.ints.unsigned;
+                  fanSpeedUpdateFrequency = mkOption {
+                    type = types.ints.unsigned;
                     default = 5;
                     description = "How often the fan speed should be updated in seconds";
                   };
 
-                  movingAverageInterval = lib.mkOption {
-                    type = lib.types.ints.unsigned;
+                  movingAverageInterval = mkOption {
+                    type = types.ints.unsigned;
                     default = 25;
                     description = "Interval (seconds) of the last temperatures to use to calculate the average temperature";
                   };
 
-                  speedCurve = lib.mkOption {
+                  speedCurve = mkOption {
                     default = [ ];
                     description = "How should the speed curve look like";
-                    type = lib.types.listOf (
-                      lib.types.submodule {
+                    type = types.listOf (
+                      types.submodule {
                         options = {
-                          temp = lib.mkOption {
-                            type = lib.types.int;
+                          temp = mkOption {
+                            type = types.either types.float types.int;
                             default = 0;
                             description = "Temperature in °C at which the fan speed should be changed";
                           };
 
-                          speed = lib.mkOption {
-                            type = lib.types.ints.between 0 100;
+                          speed = mkOption {
+                            type = types.ints.between 0 100;
                             default = 0;
                             description = "Percent how fast the fan should run at";
                           };
-
                         };
                       }
                     );
@@ -95,34 +118,47 @@ in
     };
   };
 
-  config =
-    let
-      defaultConfig = builtins.fromJSON (builtins.readFile "${cfg.package}/share/fw-fanctrl/config.json");
-      finalConfig = lib.attrsets.recursiveUpdate defaultConfig cfg.config;
-      configFile = configFormat.generate "custom.json" finalConfig;
-    in
-    lib.mkIf cfg.enable {
-      environment.systemPackages = [
-        cfg.package
-        cfg.ectoolPackage
-      ];
-
-      systemd.services.fw-fanctrl = {
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      fw-fanctrl
+      cfg.frameworkToolPackage
+    ];
+
+    systemd.services = {
+      fw-fanctrl = {
         description = "Framework Fan Controller";
         after = [ "multi-user.target" ];
         serviceConfig = {
           Type = "simple";
           Restart = "always";
-          ExecStart = "${lib.getExe cfg.package} --output-format JSON run --config ${configFile} --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
-          ExecStopPost = "${lib.getExe cfg.ectoolPackage} autofanctrl";
+          ExecStart = "${lib.getExe fw-fanctrl} --output-format JSON run --config ${finalConfig} --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
+          ExecStopPost = "${lib.getExe cfg.frameworkToolPackage} --autofanctrl";
         };
         wantedBy = [ "multi-user.target" ];
       };
 
+      fw-fanctrl-suspend = {
+        description = "Framework Fan Controller sleep hook";
+        before = [ "sleep.target" ];
+        unitConfig = {
+          StopWhenUnneeded = "yes";
+        };
+        requires = [ "fw-fanctrl.service" ];
+        after = [ "fw-fanctrl.service" ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = "yes";
+          ExecStart = "${lib.getExe fw-fanctrl} pause";
+          ExecStop = "${lib.getExe fw-fanctrl} resume";
+        };
+        wantedBy = [ "sleep.target" ];
+      };
+
       # Create suspend config
       environment.etc."systemd/system-sleep/fw-fanctrl-suspend.sh".source =
         "${cfg.package}/share/fw-fanctrl/fw-fanctrl-suspend";
     };
+  };
 
   meta = {
     maintainers = [ lib.maintainers.Svenum ];
