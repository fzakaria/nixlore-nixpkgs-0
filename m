From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer/cd-dvd/iso-image: include memtest86+ in grub menu
Date: Wed, 29 Oct 2025 21:12:57 +0000
Message-ID: <456817.patch.dcb0423368ae@nixpkgs.nixlore.dev>
In-Reply-To: <456817@nixpkgs.nixlore.dev>
References: <456817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456817/commits/dcb0423368ae41922a6555d08892520d5b0f3864
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We previously only did this for Syslinux, which we don't use on UEFI machines.

Co-authored-by: Lee Bousfield <ljbousfield@gmail.com>
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 76a1517d9dae..60ba783b0466 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -459,6 +459,11 @@ let
             }
           fi
         ''}
+        ${lib.optionalString config.boot.loader.grub.memtest86.enable ''
+          menuentry 'Memtest86+' --class debug {
+            linux (\$root)/boot/memtest.bin ${toString config.boot.loader.grub.memtest86.params}
+          }
+        ''}
         menuentry 'Firmware Setup' --class settings {
           fwsetup
           clear
