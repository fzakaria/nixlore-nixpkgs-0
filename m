From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/frigate: add hailo8l detector support
Date: Mon, 16 Nov 2026 02:16:54 +0000
Message-ID: <588853.patch.8835b42144b3@nixpkgs.nixlore.dev>
In-Reply-To: <588853@nixpkgs.nixlore.dev>
References: <588853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588853/commits/8835b42144b3da9be7283667e4fbeea214707faa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Infers the required kernel driver and firmware from the detector config.
---
 nixos/modules/services/video/frigate.nix | 26 +++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 9f30265e8322..28b6a7208834 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -145,10 +145,27 @@ let
 
   # Discover configured detectors for acceleration support
   detectors = attrValues cfg.settings.detectors or { };
-  withCoralUSB = any (d: d.type == "edgetpu" && hasPrefix "usb" d.device or "") detectors;
-  withCoralPCI = any (d: d.type == "edgetpu" && hasPrefix "pci" d.device or "") detectors;
+
+  hasDetector =
+    {
+      type,
+      devicePrefix ? null,
+    }:
+    any (
+      d: d.type == type && (devicePrefix == null || hasPrefix devicePrefix (d.device or ""))
+    ) detectors;
+
+  withCoralUSB = hasDetector {
+    type = "edgetpu";
+    devicePrefix = "usb";
+  };
+  withCoralPCI = hasDetector {
+    type = "edgetpu";
+    devicePrefix = "pci";
+  };
   withCoral = withCoralPCI || withCoralUSB;
-  withOpenVINO = any (d: d.type == "openvino") detectors;
+  withHailo8l = hasDetector { type = "hailo8l"; };
+  withOpenVINO = hasDetector { type = "openvino"; };
 in
 
 {
@@ -718,6 +735,9 @@ in
       pcie.enable = mkDefault withCoralPCI;
     };
 
+    boot.extraModulePackages = lib.optionals withHailo8l [ config.boot.kernelPackages.hailo8 ];
+    hardware.firmware = lib.optionals withHailo8l [ pkgs.hailo8-firmware ];
+
     users.users.frigate = {
       isSystemUser = true;
       group = "frigate";
