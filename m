From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware.fw-fanctrl: add package option and refactor using lib.attrsets.recursiveUpdate
Date: Thu, 24 Jul 2025 12:08:59 +0000
Message-ID: <428029.patch.15ad26705be8@nixpkgs.nixlore.dev>
In-Reply-To: <428029@nixpkgs.nixlore.dev>
References: <428029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428029/commits/15ad26705be8bcb7a8b1af6078e71a1de399b83b
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically services have a `package` option, so it can be set externally
if users are running the stable version but want the package from
unstable, or devs want to test a package from their flake in production.
Really useful in many situations!

Also, the previous implementation was using `pkgs.runCommand` which is
discouraged due to
[IFD](https://nix.dev/manual/nix/2.26/language/import-from-derivation)
(import from derivation) leading to potential slowdowns during
evaluation. I opted for reading the json file and using
[lib.attrsets.recursiveUpdate](https://ryantm.github.io/nixpkgs/functions/library/attrsets/#function-library-lib.attrsets.recursiveUpdate)
to update the default values with the user provided ones.
---
 nixos/modules/hardware/fw-fanctrl.nix | 59 ++++++++++++++-------------
 1 file changed, 31 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
index 6cb7aa307bd3..7c4413cdc05c 100644
--- a/nixos/modules/hardware/fw-fanctrl.nix
+++ b/nixos/modules/hardware/fw-fanctrl.nix
@@ -4,21 +4,18 @@
   pkgs,
   ...
 }:
-
 let
-  cfg = config.hardware.fw-fanctrl;
-
   configFormat = pkgs.formats.json { };
-  configOption = configFormat.generate "config.json" cfg.config;
-
-  configFile = pkgs.runCommand "configFile" { } ''
-    ${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${pkgs.fw-fanctrl}/share/fw-fanctrl/config.json ${configOption} > $out
-  '';
+  cfg = config.hardware.fw-fanctrl;
 in
 {
   options.hardware.fw-fanctrl = {
     enable = lib.mkEnableOption "the fw-fanctrl systemd service and install the needed packages";
 
+    package = lib.mkPackageOption pkgs "fw-fanctrl" { };
+
+    ectoolPackage = lib.mkPackageOption pkgs "fw-ectool" { };
+
     disableBatteryTempCheck = lib.mkOption {
       type = lib.types.bool;
       default = false;
@@ -98,30 +95,36 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = with pkgs; [
-      fw-fanctrl
-      fw-ectool
-    ];
+  config =
+    let
+      defaultConfig = builtins.fromJSON (builtins.readFile "${cfg.package}/share/fw-fanctrl/config.json");
+      finalConfig = lib.attrsets.recursiveUpdate defaultConfig cfg.config;
+      configFile = configFormat.generate "custom.json" finalConfig;
+    in
+    lib.mkIf cfg.enable {
+      environment.systemPackages = [
+        cfg.package
+        cfg.ectoolPackage
+      ];
 
-    systemd.services.fw-fanctrl = {
-      description = "Framework Fan Controller";
-      after = [ "multi-user.target" ];
-      serviceConfig = {
-        Type = "simple";
-        Restart = "always";
-        ExecStart = "${lib.getExe pkgs.fw-fanctrl} --output-format JSON run --config ${configFile} --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
-        ExecStopPost = "${lib.getExe pkgs.fw-ectool} autofanctrl";
+      systemd.services.fw-fanctrl = {
+        description = "Framework Fan Controller";
+        after = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "simple";
+          Restart = "always";
+          ExecStart = "${lib.getExe cfg.package} --output-format JSON run --config ${configFile} --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
+          ExecStopPost = "${lib.getExe cfg.ectoolPackage} autofanctrl";
+        };
+        wantedBy = [ "multi-user.target" ];
       };
-      wantedBy = [ "multi-user.target" ];
-    };
 
-    # Create suspend config
-    environment.etc."systemd/system-sleep/fw-fanctrl-suspend.sh".source =
-      "${pkgs.fw-fanctrl}/share/fw-fanctrl/fw-fanctrl-suspend";
-  };
+      # Create suspend config
+      environment.etc."systemd/system-sleep/fw-fanctrl-suspend.sh".source =
+        "${cfg.package}/share/fw-fanctrl/fw-fanctrl-suspend";
+    };
 
   meta = {
-    maintainers = pkgs.fw-fanctrl.meta.maintainers;
+    maintainers = [ lib.maintainers.Svenum ];
   };
 }
