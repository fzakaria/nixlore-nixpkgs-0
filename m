From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hardware: add antec case temperature sensor support
Date: Thu, 10 Dec 2026 00:52:07 +0000
Message-ID: <600111.patch.6ea96270e018@nixpkgs.nixlore.dev>
In-Reply-To: <600111@nixpkgs.nixlore.dev>
References: <600111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600111/commits/6ea96270e018994e71b2e398eb59aefa27f9222c
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/fiio-k7.nix | 21 +++++++++++++++++++++
 nixos/modules/module-list.nix      |  1 +
 2 files changed, 22 insertions(+)
 create mode 100644 nixos/modules/hardware/fiio-k7.nix

diff --git a/nixos/modules/hardware/fiio-k7.nix b/nixos/modules/hardware/fiio-k7.nix
new file mode 100644
index 000000000000..6c0f81695d1e
--- /dev/null
+++ b/nixos/modules/hardware/fiio-k7.nix
@@ -0,0 +1,21 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}: let
+  cfg = config.hardware.fiio-k7;
+
+  inherit (lib.options) mkEnableOption;
+  inherit (lib.modules) mkIf;
+in {
+  options.hardware.fiio-k7.enable = mkEnableOption "support for the fiio-k7 dac";
+  config = mkIf cfg.enable {
+    services.udev.packages = [pkgs.fiio-k7-udev-rules];
+    boot = {
+      initrd.services.udev.packages = [pkgs.fiio-k7-udev-rules];
+      kernelParams = ["usbcore.quirks=2972:0047:bg"];
+      kernelModules = ["snd_usb_audio"];
+    };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8640bb985aac..0856d33f7100 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -70,6 +70,7 @@
   ./hardware/device-tree.nix
   ./hardware/digitalbitbox.nix
   ./hardware/facter
+  ./hardware/fiio-k7.nix
   ./hardware/flipperzero.nix
   ./hardware/flirc.nix
   ./hardware/fw-fanctrl.nix
