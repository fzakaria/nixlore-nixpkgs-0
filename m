From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/grub: insmod efi_uga on i386 and x86_64 only
Date: Sat, 27 Sep 2025 07:44:06 +0000
Message-ID: <446563.patch.33755e544dbb@nixpkgs.nixlore.dev>
In-Reply-To: <446563@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563/commits/33755e544dbb23f26f47c38a5a33d9b48c429cb1
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The insmod efi_gop and insmod efi_uga directives load two modules for
EFI-based video support. On most systems the efi_gop module is enough.
The efi_uga module is only useful and available for legacy system on
i386 and x86_64. Therefore, we load the efi_uga module conditionally.
---
 nixos/modules/system/boot/loader/grub/install-grub.pl | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index f5ae844da21f..12a3bcded24c 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -337,7 +337,9 @@ $conf .= "
     # Setup the graphics stack for bios and efi systems
     if [ \"\${grub_platform}\" = \"efi\" ]; then
       insmod efi_gop
-      insmod efi_uga
+      if [ \"\${grub_cpu}\" = \"i386\" -o \"\${grub_cpu}\" = \"x86_64\"]; then
+        insmod efi_uga
+      fi
     else
       insmod vbe
     fi
