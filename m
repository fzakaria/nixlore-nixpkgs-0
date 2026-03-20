From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/katana-usb-audio: init
Date: Fri, 20 Mar 2026 21:29:14 +0000
Message-ID: <501771.patch.0eb337c48c09@nixpkgs.nixlore.dev>
In-Reply-To: <501771@nixpkgs.nixlore.dev>
References: <501771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501771/commits/0eb337c48c090de358bf712bd6129a8be7bba03f
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/katana-usb-audio.nix | 19 +++++++++++++++++++
 nixos/modules/module-list.nix               |  1 +
 2 files changed, 20 insertions(+)
 create mode 100644 nixos/modules/hardware/katana-usb-audio.nix

diff --git a/nixos/modules/hardware/katana-usb-audio.nix b/nixos/modules/hardware/katana-usb-audio.nix
new file mode 100644
index 000000000000..c680bc579846
--- /dev/null
+++ b/nixos/modules/hardware/katana-usb-audio.nix
@@ -0,0 +1,19 @@
+{ config, lib, ... }:
+
+let
+  cfg = config.hardware.katana-usb-audio;
+  katana-usb-audio = config.boot.kernelPackages.katana-usb-audio;
+in
+{
+  options.hardware.katana-usb-audio = {
+    enable = lib.mkEnableOption "Enables the kernel module an udev rules for the Creative Katana Soundblaster";
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot.kernelModules = [ "katana-usb-audio" ];
+    boot.extraModulePackages = [ katana-usb-audio ];
+    services.udev.packages = [ katana-usb-audio ];
+  };
+
+  meta.maintainers = [ lib.maintainers.Svenum ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7ed613ef87f0..0b4e9ad3ab18 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -79,6 +79,7 @@
   ./hardware/infiniband.nix
   ./hardware/inputmodule.nix
   ./hardware/iosched.nix
+  ./hardware/katana-usb-audio.nix
   ./hardware/keyboard/qmk.nix
   ./hardware/keyboard/teck.nix
   ./hardware/keyboard/uhk.nix
