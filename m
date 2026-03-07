From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixosTests/common: switch to virtio-gpu-pci driver
Date: Sat, 07 Mar 2026 16:29:34 +0000
Message-ID: <497616.patch.f54c5760d55a@nixpkgs.nixlore.dev>
In-Reply-To: <497616@nixpkgs.nixlore.dev>
References: <497616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497616/commits/f54c5760d55a02b5547123054b28e158aae4de90
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works on aarch64 while "-vga virtio" does not.
---
 nixos/tests/common/wayland-cage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/common/wayland-cage.nix b/nixos/tests/common/wayland-cage.nix
index fd0700941392..38b052a0773e 100644
--- a/nixos/tests/common/wayland-cage.nix
+++ b/nixos/tests/common/wayland-cage.nix
@@ -8,6 +8,6 @@
   };
 
   virtualisation = {
-    qemu.options = [ "-vga virtio" ];
+    qemu.options = [ "-vga none -device virtio-gpu-pci" ];
   };
 }
