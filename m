From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Fri, 22 Aug 2025 03:25:34 +0000
Message-ID: <435753.patch.2b601fc98934@nixpkgs.nixlore.dev>
In-Reply-To: <435753@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753/commits/2b601fc989342999bcfeda6132f5bca7e6909722
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.ventoy.net/en/compatible.html
---
 .../cd-dvd/iso-image-ventoy-compat.nix        | 64 +++++++++++++++++++
 nixos/modules/installer/cd-dvd/iso-image.nix  |  1 +
 2 files changed, 65 insertions(+)
 create mode 100644 nixos/modules/installer/cd-dvd/iso-image-ventoy-compat.nix

diff --git a/nixos/modules/installer/cd-dvd/iso-image-ventoy-compat.nix b/nixos/modules/installer/cd-dvd/iso-image-ventoy-compat.nix
new file mode 100644
index 000000000000..2614b07e8c7f
--- /dev/null
+++ b/nixos/modules/installer/cd-dvd/iso-image-ventoy-compat.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+
+{
+  options.isoImage.ventoyCompatProtocol = lib.mkEnableOption "the Ventoy Compatible protocol" // {
+    default = true;
+    example = false;
+  };
+
+  config = lib.mkIf config.isoImage.ventoyCompatProtocol {
+    isoImage.contents = [
+      {
+        source = pkgs.writeText "ventoy.dat" "";
+        target = "/ventoy.dat";
+      }
+    ];
+
+    boot.initrd.availableKernelModules = [
+      "efivarfs"
+      "exfat"
+    ];
+
+    boot.initrd.systemd = {
+      packages = [ pkgs.ventoy-compat-protocol ];
+      extraBin.ventoy-compat-protocol = "${pkgs.ventoy-compat-protocol}/bin/ventoy-compat-protocol";
+      contents."/etc/systemd/system-generators/ventoy-compat-protocol-generator".source =
+        "${pkgs.ventoy-compat-protocol}/bin/ventoy-compat-protocol-generator";
+    };
+
+    boot.initrd.services.udev.packages = lib.mkIf config.boot.initrd.systemd.enable [
+      pkgs.ventoy-compat-protocol
+    ];
+
+    boot.initrd.extraUdevRulesCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
+      cp ${pkgs.ventoy-compat-protocol}/lib/udev/rules.d/70-ventoy.rules $out/
+      substituteInPlace "$out/70-ventoy.rules" \
+        --replace ${pkgs.ventoy-compat-protocol}/bin/ventoy-compat-protocol \
+        ${config.system.build.extraUtils}/bin/ventoy-compat-protocol
+    '';
+    boot.initrd.extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
+      copy_bin_and_libs ${pkgs.ventoy-compat-protocol}/bin/ventoy-compat-protocol
+      copy_bin_and_libs ${pkgs.util-linux}/bin/losetup
+    '';
+    boot.initrd.postDeviceCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
+      ventoy-compat-protocol detect-hook || fail
+
+      if [ -e /sys/firmware/efi ]; then
+        mkdir -p /sys/firmware/efi/efivars
+        mount -t efivarfs efivarfs /sys/firmware/efi/efivars
+      fi
+
+      if iso_path="$(ventoy-compat-protocol print-iso-path)"; then
+        waitDevice /dev/ventoy
+        mkdir /run/ventoy
+        mount -t "$(ventoy-compat-protocol print-file-system)" /dev/ventoy /run/ventoy || fail
+        losetup -P -f /run/ventoy"$iso_path" || fail
+      fi
+    '';
+  };
+}
diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index ad8dc763570d..5962e3050e06 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -548,6 +548,7 @@ in
       ];
     })
     ../../image/file-options.nix
+    ./iso-image-ventoy-compat.nix
   ];
 
   options = {
