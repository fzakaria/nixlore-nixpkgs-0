From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: (Aarch64) enable to remove -device virtio-gpu-pci
Date: Tue, 02 Jun 2026 18:55:37 +0000
Message-ID: <527160.r4412750314@nixpkgs.nixlore.dev>
In-Reply-To: <527160@nixpkgs.nixlore.dev>
References: <527160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527160#pullrequestreview-4412750314
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've already got `virtioKeyboard`, so how about we call this option `virtioGpuPci`? We can also piggy-back on `default` instead of doing `&&`, like so:

```patch
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 3055e4b6e2d8..668a8240c819 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -774,16 +774,6 @@ in
         '';
       };
 
-      enableAarch64VirtioGpuPciDevice = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Whether to add to QEMU's command arguments `-device virtio-gpu-pci`.
-          Relevant only for virtualisations of Aarch64 hosts.
-          The motivation for disabling this option is for cases where you don't need any display, or when you want to pass only `-device virtio-gpu-gl-pci`, without any other ``virtio-gpu` device argument.
-        '';
-      };
-
       options = mkOption {
         type = types.listOf types.str;
         default = [ ];
@@ -876,6 +866,16 @@ in
           Enable the virtio-keyboard device.
         '';
       };
+
+      virtioGpuPci = mkOption {
+        type = types.bool;
+        default = pkgs.stdenv.hostPlatform.isAarch;
+        description = ''
+          Whether to add to QEMU's command arguments `-device virtio-gpu-pci`.
+          Relevant only for virtualisations of Aarch64 hosts.
+          The motivation for disabling this option is for cases where you don't need any display, or when you want to pass only `-device virtio-gpu-gl-pci`, without any other ``virtio-gpu` device argument.
+        '';
+      };
     };
 
     virtualisation.useNixStoreImage = mkOption {
@@ -1384,13 +1384,13 @@ in
       (mkIf cfg.qemu.virtioKeyboard [
         "-device virtio-keyboard"
       ])
+      (mkIf (cfg.qemu.virtioGpuPci) [
+        "-device virtio-gpu-pci"
+      ])
       (mkIf pkgs.stdenv.hostPlatform.isx86 [
         "-usb"
         "-device usb-tablet,bus=usb-bus.0"
       ])
-      (mkIf (pkgs.stdenv.hostPlatform.isAarch && cfg.qemu.enableAarch64VirtioGpuPciDevice) [
-        "-device virtio-gpu-pci"
-      ])
       (mkIf pkgs.stdenv.hostPlatform.isAarch [
         "-device usb-ehci,id=usb0"
         "-device usb-kbd"
```

(note that I personally think that `enableXyz` is the better naming, but IMO consistency trumps personal preference)
