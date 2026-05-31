From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/hardware.fw-fanctrl: switch from ectool to framework-tool
Date: Sun, 31 May 2026 12:11:47 +0000
Message-ID: <526318.patch.fc06773d65fd@nixpkgs.nixlore.dev>
In-Reply-To: <526318@nixpkgs.nixlore.dev>
References: <526318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526318/commits/fc06773d65fdaad721e2386b9af248c14bf9ce9f
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/fw-fanctrl.nix  | 108 +++++++++++++------------
 pkgs/by-name/fw/fw-fanctrl/package.nix |   2 +-
 2 files changed, 56 insertions(+), 54 deletions(-)

diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
index 6f5b98b41f93..a6a58eb696fb 100644
--- a/nixos/modules/hardware/fw-fanctrl.nix
+++ b/nixos/modules/hardware/fw-fanctrl.nix
@@ -6,25 +6,17 @@
 }:
 let
   inherit (lib) types mkOption;
-
-  configFormat = pkgs.formats.json { };
   cfg = config.hardware.fw-fanctrl;
-
-  userConfig = settingsFormat.generate "user.json" cfg.settings;
-  finalConfig =
-    if cfg.keepDefaultStrategies then
-      pkgs.runCommand "config.json" { } ''
-        ${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${cfg.package}/share/fw-fanctrl/config.json ${userConfig} >$out
-      ''
-    else
-      userConfig;
-  fw-fanctrl =
-    if cfg.frameworkToolPackage == pkgs.framework-tool then
-      cfg.package
-    else
-      cfg.package.override { inherit (cfg) frameworkToolPackage; };
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "hardware"
+      "fw-fanctrl"
+      "ectoolPackage"
+    ] "This option was removed. Use `hardware.fw-fanctrl.frameworkToolPackage` instead.")
+  ];
+
   options.hardware.fw-fanctrl = {
     enable = lib.mkEnableOption "the fw-fanctrl systemd service and install the needed packages";
 
@@ -54,7 +46,7 @@ in
         Additional config entries for the fw-fanctrl service (documentation: <https://github.com/TamtamHero/fw-fanctrl/blob/main/doc/configuration.md>)
       '';
       type = types.submodule {
-        freeformType = types.attrsOf configFormat.type;
+        freeformType = types.attrsOf settingsFormat.type;
         options = {
           defaultStrategy = mkOption {
             type = types.str;
@@ -118,47 +110,57 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [
-      fw-fanctrl
-      cfg.frameworkToolPackage
-    ];
-
-    systemd.services = {
-      fw-fanctrl = {
-        description = "Framework Fan Controller";
-        after = [ "multi-user.target" ];
-        serviceConfig = {
-          Type = "simple";
-          Restart = "always";
-          ExecStart = "${lib.getExe fw-fanctrl} --output-format JSON run --config ${finalConfig} --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
-          ExecStopPost = "${lib.getExe cfg.frameworkToolPackage} --autofanctrl";
+  config =
+    let
+
+      userConfig = settingsFormat.generate "user.json" cfg.settings;
+      finalConfig =
+        if cfg.keepDefaultStrategies then
+          pkgs.runCommand "config.json" { } ''
+            ${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${cfg.package}/share/fw-fanctrl/config.json ${userConfig} >$out
+          ''
+        else
+          userConfig;
+
+      fw-fanctrl = cfg.package.override { framework-tool = cfg.frameworkToolPackage; };
+    in
+    lib.mkIf cfg.enable {
+      environment.systemPackages = [
+        fw-fanctrl
+        cfg.frameworkToolPackage
+      ];
+
+      systemd.services = {
+        fw-fanctrl = {
+          description = "Framework Fan Controller";
+          after = [ "multi-user.target" ];
+          serviceConfig = {
+            Type = "simple";
+            Restart = "always";
+            ExecStart = "${lib.getExe fw-fanctrl} --output-format JSON run --config ${finalConfig} --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
+            ExecStopPost = "${lib.getExe cfg.frameworkToolPackage} --autofanctrl";
+          };
+          wantedBy = [ "multi-user.target" ];
         };
-        wantedBy = [ "multi-user.target" ];
-      };
 
-      fw-fanctrl-suspend = {
-        description = "Framework Fan Controller sleep hook";
-        before = [ "sleep.target" ];
-        unitConfig = {
-          StopWhenUnneeded = "yes";
-        };
-        requires = [ "fw-fanctrl.service" ];
-        after = [ "fw-fanctrl.service" ];
-        serviceConfig = {
-          Type = "oneshot";
-          RemainAfterExit = "yes";
-          ExecStart = "${lib.getExe fw-fanctrl} pause";
-          ExecStop = "${lib.getExe fw-fanctrl} resume";
+        fw-fanctrl-suspend = {
+          description = "Framework Fan Controller sleep hook";
+          before = [ "sleep.target" ];
+          unitConfig = {
+            StopWhenUnneeded = "yes";
+          };
+          requires = [ "fw-fanctrl.service" ];
+          after = [ "fw-fanctrl.service" ];
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = "yes";
+            ExecStart = "${lib.getExe fw-fanctrl} pause";
+            ExecStop = "${lib.getExe fw-fanctrl} resume";
+          };
+          wantedBy = [ "sleep.target" ];
         };
-        wantedBy = [ "sleep.target" ];
       };
-
-      # Create suspend config
-      environment.etc."systemd/system-sleep/fw-fanctrl-suspend.sh".source =
-        "${cfg.package}/share/fw-fanctrl/fw-fanctrl-suspend";
     };
-  };
 
   meta = {
     maintainers = [ lib.maintainers.Svenum ];
diff --git a/pkgs/by-name/fw/fw-fanctrl/package.nix b/pkgs/by-name/fw/fw-fanctrl/package.nix
index 7e9cf8be7f52..f9424de50d02 100644
--- a/pkgs/by-name/fw/fw-fanctrl/package.nix
+++ b/pkgs/by-name/fw/fw-fanctrl/package.nix
@@ -25,7 +25,7 @@ python3Packages.buildPythonPackage rec {
     "--prefix"
     "PATH"
     ":"
-    (lib.makeBinPath [ fw-ectool ])
+    (lib.makeBinPath [ framework-tool ])
   ];
 
   postInstall = ''
