From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cd-dvd: Add Memtest86+ entry to ISO GRUB
Date: Tue, 14 Oct 2025 16:12:09 +0000
Message-ID: <451989.patch.b8b5a8b85877@nixpkgs.nixlore.dev>
In-Reply-To: <451989@nixpkgs.nixlore.dev>
References: <451989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451989/commits/b8b5a8b858770f638ce3e00e43f5a7bd79cc4b88
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 76a1517d9dae..fe98e4672d98 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -62,6 +62,11 @@ let
           }
         ) cfg.specialisation
       )}
+      ${lib.optionalString config.boot.loader.grub.memtest86.enable ''
+        menuentry 'Memtest86+' --class debug {
+          linux /boot/memtest.bin ${toString config.boot.loader.grub.memtest86.params}
+        }
+      ''}
     '';
 
   targetArch = if config.boot.loader.grub.forcei686 then "ia32" else pkgs.stdenv.hostPlatform.efiArch;
