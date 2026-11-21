From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/frigate: add hailo8l detector support
Date: Sat, 21 Nov 2026 04:46:12 +0000
Message-ID: <591153.patch.bbf144055492@nixpkgs.nixlore.dev>
In-Reply-To: <591153@nixpkgs.nixlore.dev>
References: <591153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591153/commits/bbf14405549220ecfbc84315851dc5bbbde6f49e
X-GitHub-Login: Gravydigger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Infers the required kernel driver and firmware from the detector config.
---
 nixos/modules/services/video/frigate.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 64410ee9d4b7..0e5f329e7e73 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -163,6 +163,7 @@ let
     devicePrefix = "pci";
   };
   withCoral = withCoralPCI || withCoralUSB;
+  withHailo8l = hasDetector { type = "hailo8l"; };
   withOpenVINO = hasDetector { type = "openvino"; };
 in
 
@@ -736,6 +737,9 @@ in
       pcie.enable = mkDefault withCoralPCI;
     };
 
+    boot.extraModulePackages = lib.optionals withHailo8l [ config.boot.kernelPackages.hailo8 ];
+    hardware.firmware = lib.optionals withHailo8l [ pkgs.hailo8-firmware ];
+
     users.users.frigate = {
       isSystemUser = true;
       group = "frigate";
