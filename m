From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: fix virtualbox-image grub-install target
Date: Sun, 09 Nov 2025 16:15:03 +0000
Message-ID: <460092.patch.45ea000a779c@nixpkgs.nixlore.dev>
In-Reply-To: <460092@nixpkgs.nixlore.dev>
References: <460092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460092/commits/45ea000a779ca80157e55cc4199a28f009b4b5a6
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/virtualbox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
index 98125aec0328..de23625abbcb 100644
--- a/nixos/tests/virtualbox.nix
+++ b/nixos/tests/virtualbox.nix
@@ -162,7 +162,7 @@ let
           cp "${cfg.system.build.kernel}/bzImage" /mnt/linux
           cp "${cfg.system.build.initialRamdisk}/initrd" /mnt/initrd
 
-          ${pkgs.grub2}/bin/grub-install --boot-directory=/mnt /dev/vda
+          ${pkgs.grub2}/bin/grub-install --target=i386-pc --boot-directory=/mnt /dev/vda
 
           cat > /mnt/grub/grub.cfg <<GRUB
           set root=hd0,1
