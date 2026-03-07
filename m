From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixosTests.dwl: remove redundant qemu option
Date: Sat, 07 Mar 2026 04:52:13 +0000
Message-ID: <497449.patch.09ea383638a7@nixpkgs.nixlore.dev>
In-Reply-To: <497449@nixpkgs.nixlore.dev>
References: <497449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497449/commits/09ea383638a752b50564d200ba5b54b7e754d1d4
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now specified in ./common/wayland-cage.nix
---
 nixos/tests/dwl.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/dwl.nix b/nixos/tests/dwl.nix
index b46c0f98ee97..6398ebeba5cf 100644
--- a/nixos/tests/dwl.nix
+++ b/nixos/tests/dwl.nix
@@ -23,9 +23,6 @@
       services.displayManager.defaultSession = lib.mkForce "dwl";
 
       programs.dwl.enable = true;
-
-      # Need to switch to a different GPU driver than the default one (-vga std) so that dwl works on aarch64-linux
-      virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
     };
 
   testScript = ''
