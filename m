From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hardware: add fiio-k7 dac support
Date: Thu, 10 Dec 2026 00:52:07 +0000
Message-ID: <600111.patch.3e6dbee87fc3@nixpkgs.nixlore.dev>
In-Reply-To: <600111@nixpkgs.nixlore.dev>
References: <600111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600111/commits/3e6dbee87fc360dfea5ac64a127730c2014ab407
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/fiio-k7.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 nixos/modules/hardware/fiio-k7.nix

diff --git a/nixos/modules/hardware/fiio-k7.nix b/nixos/modules/hardware/fiio-k7.nix
new file mode 100644
index 000000000000..d76c14e4a62f
--- /dev/null
+++ b/nixos/modules/hardware/fiio-k7.nix
@@ -0,0 +1,27 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.hardware.fiio-k7;
+
+  inherit (lib.options) mkEnableOption;
+  inherit (lib.modules) mkIf;
+in
+{
+  options.hardware.fiio-k7.enable = mkEnableOption ''
+    support for the fiio-k7 dac, ensuring the device is not spammed with power cycle requests and is properly enabled at all times.
+
+    as without this hardware module the dac frequently fails to wake alongside a previously suspended machine, and must be entirely restarted in order to regain audio.
+  '';
+  config = mkIf cfg.enable {
+    services.udev.packages = [ pkgs.fiio-k7-udev-rules ];
+    boot = {
+      initrd.services.udev.packages = [ pkgs.fiio-k7-udev-rules ];
+      kernelParams = [ "usbcore.quirks=2972:0047:bg" ];
+      kernelModules = [ "snd_usb_audio" ];
+    };
+  };
+}
