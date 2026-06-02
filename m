From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation: (Aarch64) enable to remove -device virtio-gpu-pci
Date: Tue, 02 Jun 2026 14:34:13 +0000
Message-ID: <527160.patch.f11b9c20ae37@nixpkgs.nixlore.dev>
In-Reply-To: <527160@nixpkgs.nixlore.dev>
References: <527160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527160/commits/f11b9c20ae37048de91178ea2ba6326299a352e8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 9e78baf, Aarch64 machines were added the `-device virtio-gpu-pci`
argument, to mirror `-vga std` option that was added unconditionally to
virtualised x86_64 machines. This also enabled screenshots on aarch64
machines to be taken in tests. Since then, in a7ca287, the `-vga std`
option was removed, because that is the default value of this option
embedded in QEMU since version 2.2.

Removing it from the hard-coded list of qemu options makes it possible
for the user to choose their own `-vga` value. Similarly, for Aarch
virtualised machines, choosing unconditionally the `-device virtio-gpu-pci`
option instead of e.g `-device virtio-gpu-gl-pci`, can be bothersome too - see:

https://discourse.nixos.org/t/test-an-aarch64-linux-vm-wayland-compositor-from-an-x86-64-linux-host/77416/2

This commit is similar to 44c6c2ef166cc796b417d9885b966489b23a2bf9 which
was reverted in #527048.
---
 nixos/modules/virtualisation/qemu-vm.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index c6da8d9aaa6f..3055e4b6e2d8 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -774,6 +774,16 @@ in
         '';
       };
 
+      enableAarch64VirtioGpuPciDevice = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to add to QEMU's command arguments `-device virtio-gpu-pci`.
+          Relevant only for virtualisations of Aarch64 hosts.
+          The motivation for disabling this option is for cases where you don't need any display, or when you want to pass only `-device virtio-gpu-gl-pci`, without any other ``virtio-gpu` device argument.
+        '';
+      };
+
       options = mkOption {
         type = types.listOf types.str;
         default = [ ];
@@ -1378,8 +1388,10 @@ in
         "-usb"
         "-device usb-tablet,bus=usb-bus.0"
       ])
-      (mkIf pkgs.stdenv.hostPlatform.isAarch [
+      (mkIf (pkgs.stdenv.hostPlatform.isAarch && cfg.qemu.enableAarch64VirtioGpuPciDevice) [
         "-device virtio-gpu-pci"
+      ])
+      (mkIf pkgs.stdenv.hostPlatform.isAarch [
         "-device usb-ehci,id=usb0"
         "-device usb-kbd"
         "-device usb-tablet"
