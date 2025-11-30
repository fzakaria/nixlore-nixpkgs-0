From: "Narendra S" <narendra.s1232@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/dell-bios-fan-control: init module
Date: Sun, 30 Nov 2025 04:11:39 +0000
Message-ID: <466474.patch.f107656fcf1f@nixpkgs.nixlore.dev>
In-Reply-To: <466474@nixpkgs.nixlore.dev>
References: <466474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466474/commits/f107656fcf1fb07792b88c752f2c99d54b6c8867
X-GitHub-Login: TotalyEnglizLitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hardware/dell-bios-fan-control.nix        | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 nixos/modules/services/hardware/dell-bios-fan-control.nix

diff --git a/nixos/modules/services/hardware/dell-bios-fan-control.nix b/nixos/modules/services/hardware/dell-bios-fan-control.nix
new file mode 100644
index 000000000000..c5af2f556322
--- /dev/null
+++ b/nixos/modules/services/hardware/dell-bios-fan-control.nix
@@ -0,0 +1,45 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.dell-bios-fan-control;
+  package = cfg.package;
+in
+{
+  options.services.dell-bios-fan-control = {
+    enable = lib.mkEnableOption "Disable BIOS fan control on some older Dell laptops.";
+    package = lib.mkPackageOption pkgs "dell-bios-fan-control" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ package ];
+
+    systemd.services.dell-bios-fan-control = {
+      description = "Disables BIOS control of fans at boot";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "dell-bios-fan-control-resume.service" ];
+
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "${package}/bin/dell-bios-fan-control 0";
+        ExecStop = "${package}/bin/dell-bios-fan-control 1";
+        RemainAfterExit = true;
+      };
+    };
+
+    systemd.services.dell-bios-fan-control-resume = {
+      description = "Restart dell-bios-fan-control on resume";
+      after = [ "suspend.target" ];
+      wantedBy = [ "suspend.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${pkgs.bash}/bin/sh -c '${pkgs.coreutils}/bin/sleep 30 && ${config.systemd.package}/bin/systemctl --no-block restart dell-bios-fan-control.service'";
+      };
+    };
+  };
+}
