From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos/amazon-image: mount the ESP at boot.loader.efi.efiSysMountPoint
Date: Mon, 02 Nov 2026 17:25:23 +0000
Message-ID: <582325.patch.3260657f3dd9@nixpkgs.nixlore.dev>
In-Reply-To: <582325@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325/commits/3260657f3dd9787ba5c9e57e185bafba82e1c6e5
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New images keep /boot on the root file system and mount the ESP at
/boot/efi. The default stays /boot, so existing instances keep their
mount.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/virtualisation/amazon-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index e9f175c7ea15..b5b0f4fe7299 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -48,7 +48,7 @@ in
       }
     );
 
-    fileSystems."/boot" = mkIf (efiBoot || cfg.zfs.enable) (
+    fileSystems.${config.boot.loader.efi.efiSysMountPoint} = mkIf (efiBoot || cfg.zfs.enable) (
       lib.mkDefault {
         # The ZFS image uses a partition labeled ESP whether or not we're
         # booting with EFI.
