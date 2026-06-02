From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/virtualisation: remove hard-coded virtio-gpu-pci device from aarch machines"
Date: Tue, 02 Jun 2026 08:20:49 +0000
Message-ID: <527048.patch.9d1a8dba4250@nixpkgs.nixlore.dev>
In-Reply-To: <527048@nixpkgs.nixlore.dev>
References: <527048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527048/commits/9d1a8dba42504f817bcbff369e7cb1edc7242a05
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 44c6c2ef166cc796b417d9885b966489b23a2bf9.

The change breaks nixosTests.login, blocking channels.
---
 nixos/modules/virtualisation/qemu-vm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 4fe5ed1e56c0..c6da8d9aaa6f 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1379,6 +1379,7 @@ in
         "-device usb-tablet,bus=usb-bus.0"
       ])
       (mkIf pkgs.stdenv.hostPlatform.isAarch [
+        "-device virtio-gpu-pci"
         "-device usb-ehci,id=usb0"
         "-device usb-kbd"
         "-device usb-tablet"
