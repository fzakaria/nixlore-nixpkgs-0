From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/fw-fanctrl: avoid IFD
Date: Sun, 19 Apr 2026 15:21:10 +0000
Message-ID: <511425.patch.8f2d19ab1092@nixpkgs.nixlore.dev>
In-Reply-To: <511425@nixpkgs.nixlore.dev>
References: <511425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511425/commits/8f2d19ab109246e55cdf21b391fdb3eee55df107
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

15ad26705be8bcb7a8b1af6078e71a1de399b83b actually introduces IFD
---
 nixos/modules/hardware/fw-fanctrl.nix | 51 +++++++++++++--------------
 1 file changed, 25 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
index 01c18dbb7415..587ac3fcd09b 100644
--- a/nixos/modules/hardware/fw-fanctrl.nix
+++ b/nixos/modules/hardware/fw-fanctrl.nix
@@ -9,6 +9,11 @@ let
 
   settingsFormat = pkgs.formats.json { };
   cfg = config.hardware.fw-fanctrl;
+
+  userConfig = settingsFormat.generate "user.json" cfg.settings;
+  finalConfig = pkgs.runCommand "config.json" { } ''
+    ${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${cfg.package}/share/fw-fanctrl/config.json ${userConfig} >$out
+  '';
 in
 {
   imports = [
@@ -105,35 +110,29 @@ in
     };
   };
 
-  config =
-    let
-      defaultConfig = builtins.fromJSON (builtins.readFile "${cfg.package}/share/fw-fanctrl/config.json");
-      finalConfig = lib.attrsets.recursiveUpdate defaultConfig cfg.settings;
-      configFile = settingsFormat.generate "custom.json" finalConfig;
-    in
-    lib.mkIf cfg.enable {
-      environment.systemPackages = [
-        cfg.package
-        cfg.ectoolPackage
-      ];
-
-      systemd.services.fw-fanctrl = {
-        description = "Framework Fan Controller";
-        after = [ "multi-user.target" ];
-        serviceConfig = {
-          Type = "simple";
-          Restart = "always";
-          ExecStart = "${lib.getExe cfg.package} --output-format JSON run --config ${configFile} --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
-          ExecStopPost = "${lib.getExe cfg.ectoolPackage} autofanctrl";
-        };
-        wantedBy = [ "multi-user.target" ];
-      };
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.package
+      cfg.ectoolPackage
+    ];
 
-      # Create suspend config
-      environment.etc."systemd/system-sleep/fw-fanctrl-suspend.sh".source =
-        "${cfg.package}/share/fw-fanctrl/fw-fanctrl-suspend";
+    systemd.services.fw-fanctrl = {
+      description = "Framework Fan Controller";
+      after = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "simple";
+        Restart = "always";
+        ExecStart = "${lib.getExe cfg.package} --output-format JSON run --config ${finalConfig} --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
+        ExecStopPost = "${lib.getExe cfg.ectoolPackage} autofanctrl";
+      };
+      wantedBy = [ "multi-user.target" ];
     };
 
+    # Create suspend config
+    environment.etc."systemd/system-sleep/fw-fanctrl-suspend.sh".source =
+      "${cfg.package}/share/fw-fanctrl/fw-fanctrl-suspend";
+  };
+
   meta = {
     maintainers = [ lib.maintainers.Svenum ];
   };
