From: "Scandiravian" <nixos@scandiravian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/facter: enable trackpoint if detected
Date: Sat, 25 Apr 2026 10:51:24 +0000
Message-ID: <513337.patch.9aec9ed55d6b@nixpkgs.nixlore.dev>
In-Reply-To: <513337@nixpkgs.nixlore.dev>
References: <513337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513337/commits/9aec9ed55d6ba30ec87e05e2a65264c4635a1e59
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/default.nix    |  1 +
 nixos/modules/hardware/facter/trackpoint.nix | 23 ++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 nixos/modules/hardware/facter/trackpoint.nix

diff --git a/nixos/modules/hardware/facter/default.nix b/nixos/modules/hardware/facter/default.nix
index 7174f4afe160..8e016b7b0f83 100644
--- a/nixos/modules/hardware/facter/default.nix
+++ b/nixos/modules/hardware/facter/default.nix
@@ -17,6 +17,7 @@
     ./keyboard.nix
     ./networking
     ./system.nix
+    ./trackpoint.nix
     ./virtualisation.nix
   ];
 
diff --git a/nixos/modules/hardware/facter/trackpoint.nix b/nixos/modules/hardware/facter/trackpoint.nix
new file mode 100644
index 000000000000..33e46047de3a
--- /dev/null
+++ b/nixos/modules/hardware/facter/trackpoint.nix
@@ -0,0 +1,23 @@
+{ lib, config, ... }:
+let
+  cfg = config.hardware.facter;
+
+  isTrackpoint = device: device.mouse_type.name == "Track Point";
+
+  # Trackpoint devices does not seem to be added to `report.hardware.mouse`, but
+  # are available in `report.smbios.pointing_device`
+  pointingDevices = lib.attrByPath [ "report" "smbios" "pointing_device" ] [ ] cfg;
+in
+{
+  options.hardware.facter.detected.trackpoint.enable =
+    lib.mkEnableOption "Trackpoint input device"
+    // {
+      default = lib.any isTrackpoint pointingDevices;
+      defaultText = "Enabled if trackpoint is found in facter report";
+    };
+
+  config.hardware.trackpoint = lib.mkIf (cfg.enable && cfg.detected.trackpoint.enable) {
+    enable = lib.mkDefault cfg.detected.trackpoint.enable;
+    emulateWheel = lib.mkDefault cfg.detected.trackpoint.enable;
+  };
+}
