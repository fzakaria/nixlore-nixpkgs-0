From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixosTests/common: switch to virtio-gpu-pci driver
Date: Sat, 07 Mar 2026 04:52:09 +0000
Message-ID: <497449.patch.0f6270062e41@nixpkgs.nixlore.dev>
In-Reply-To: <497449@nixpkgs.nixlore.dev>
References: <497449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497449/commits/0f6270062e413f3d58409f02f5caa42b39eac8a1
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
