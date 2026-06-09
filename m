From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fw-fanctrl: 1.0.4 -> 1.1.0
Date: Tue, 09 Jun 2026 01:12:14 +0000
Message-ID: <529725.patch.a27851901d6c@nixpkgs.nixlore.dev>
In-Reply-To: <529725@nixpkgs.nixlore.dev>
References: <529725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529725/commits/a27851901d6c6279f774890bc9edff7031c743d0
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/fw-fanctrl.nix  | 33 +++++++++++++++++++++-----
 pkgs/by-name/fw/fw-fanctrl/package.nix | 12 ++++------
 2 files changed, 31 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
index 01df7ae3fb5f..c9358d57ee94 100644
--- a/nixos/modules/hardware/fw-fanctrl.nix
+++ b/nixos/modules/hardware/fw-fanctrl.nix
@@ -9,12 +9,23 @@ let
   cfg = config.hardware.fw-fanctrl;
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule
+      [
+        "hardware"
+        "fw-fanctrl"
+        "ectoolPackage"
+      ]
+      "The underlying tool has been changed from fw-ectool to framework-tool, which is now configurable via hardware.fw-fanctrl.frameworkToolPackage."
+    )
+  ];
+
   options.hardware.fw-fanctrl = {
     enable = lib.mkEnableOption "the fw-fanctrl systemd service and install the needed packages";
 
     package = lib.mkPackageOption pkgs "fw-fanctrl" { };
 
-    ectoolPackage = lib.mkPackageOption pkgs "fw-ectool" { };
+    frameworkToolPackage = lib.mkPackageOption pkgs "framework-tool" { };
 
     disableBatteryTempCheck = lib.mkOption {
       type = lib.types.bool;
@@ -104,7 +115,7 @@ in
     lib.mkIf cfg.enable {
       environment.systemPackages = [
         cfg.package
-        cfg.ectoolPackage
+        cfg.frameworkToolPackage
       ];
 
       systemd.services.fw-fanctrl = {
@@ -114,14 +125,24 @@ in
           Type = "simple";
           Restart = "always";
           ExecStart = "${lib.getExe cfg.package} --output-format JSON run --config ${configFile} --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
-          ExecStopPost = "${lib.getExe cfg.ectoolPackage} autofanctrl";
+          ExecStopPost = "${lib.getExe cfg.frameworkToolPackage} --autofanctrl";
         };
         wantedBy = [ "multi-user.target" ];
       };
 
-      # Create suspend config
-      environment.etc."systemd/system-sleep/fw-fanctrl-suspend.sh".source =
-        "${cfg.package}/share/fw-fanctrl/fw-fanctrl-suspend";
+      systemd.services.fw-fanctrl-suspend = {
+        description = "Framework Fan Controller sleep hook";
+        before = [ "sleep.target" ];
+        after = [ "fw-fanctrl.service" ];
+        requires = [ "fw-fanctrl.service" ];
+        wantedBy = [ "sleep.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          ExecStart = "${lib.getExe cfg.package} pause";
+          ExecStop = "${lib.getExe cfg.package} resume";
+        };
+      };
     };
 
   meta = {
diff --git a/pkgs/by-name/fw/fw-fanctrl/package.nix b/pkgs/by-name/fw/fw-fanctrl/package.nix
index 0fed7d03f343..34dac8309ae6 100644
--- a/pkgs/by-name/fw/fw-fanctrl/package.nix
+++ b/pkgs/by-name/fw/fw-fanctrl/package.nix
@@ -1,35 +1,31 @@
 {
   lib,
   python3Packages,
-  fw-ectool,
+  framework-tool,
   fetchFromGitHub,
 }:
 
 python3Packages.buildPythonPackage rec {
   pname = "fw-fanctrl";
-  version = "1.0.4";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TamtamHero";
     repo = "fw-fanctrl";
     tag = "v${version}";
-    hash = "sha256-lwuBbyJnWUAXkKemhsdx73fAzO2QX2n81az074hGkzI=";
+    hash = "sha256-UFjKzCQ5QBw6t7LZ3d2Nk1G8WcsuuLkZkEkx0Sf6ndw=";
   };
 
   build-system = [ python3Packages.setuptools ];
 
   dependencies = [ python3Packages.jsonschema ];
 
-  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ fw-ectool ]}" ];
+  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ framework-tool ]}" ];
 
   postInstall = ''
     mkdir -p $out/share/fw-fanctrl
     install -m 644 $src/src/fw_fanctrl/_resources/config.json $out/share/fw-fanctrl/config.json
-    install -m 755 $src/services/system-sleep/fw-fanctrl-suspend $out/share/fw-fanctrl/fw-fanctrl-suspend
-    patchShebangs --build $out/share/fw-fanctrl/fw-fanctrl-suspend
-    substituteInPlace $out/share/fw-fanctrl/fw-fanctrl-suspend \
-      --replace-fail '"%PYTHON_SCRIPT_INSTALLATION_PATH%"' $out/bin/fw-fanctrl
   '';
 
   meta = {
