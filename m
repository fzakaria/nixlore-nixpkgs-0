From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hardware: add fiio-k7 dac support
Date: Thu, 10 Dec 2026 00:52:07 +0000
Message-ID: <600111.patch.e3bca92e400f@nixpkgs.nixlore.dev>
In-Reply-To: <600111@nixpkgs.nixlore.dev>
References: <600111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600111/commits/e3bca92e400f7f66a042f2bbb673546480aa8670
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/fiio-k7.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 nixos/modules/hardware/fiio-k7.nix

diff --git a/nixos/modules/hardware/fiio-k7.nix b/nixos/modules/hardware/fiio-k7.nix
new file mode 100644
index 000000000000..2212197b4154
--- /dev/null
+++ b/nixos/modules/hardware/fiio-k7.nix
@@ -0,0 +1,25 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}: let
+    cfg = config.hardware.fiio-k7;
+
+    inherit (lib.options) mkEnableOption;
+    inherit (lib.modules) mkIf;
+in {
+  options.hardware.fiio-k7.enable = mkEnableOption ''
+    support for the fiio-k7 dac, ensuring the device is not spammed with power cycle requests and is properly enabled at all times.
+
+    as without this hardware module the dac frequently fails to wake alongside a previously suspended machine, and must be entirely restarted in order to regain audio.
+  ''
+  config = mkIf cfg.enable {
+    services.udev.packages = [pkgs.fiio-k7-udev-rules];
+    boot = {
+      initrd.services.udev.packages = [pkgs.fiio-k7-udev-rules];
+      kernelParams = ["usbcore.quirks=2972:0047:bg"];
+      kernelModules = ["snd_usb_audio"];
+    };
+  };
+}
