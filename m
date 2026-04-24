From: "Breno Ramalho Lemes" <breno@br-lemes.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/memtest86: add --class memtest to grub entry
Date: Fri, 24 Apr 2026 03:06:07 +0000
Message-ID: <512973.patch.d829298363c4@nixpkgs.nixlore.dev>
In-Reply-To: <512973@nixpkgs.nixlore.dev>
References: <512973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512973/commits/d829298363c4fa0313fe2a8a62b70a52ca62b412
X-GitHub-Login: br-lemes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/grub/memtest.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/grub/memtest.nix b/nixos/modules/system/boot/loader/grub/memtest.nix
index fb3db9ee31cb..edc8756dc705 100644
--- a/nixos/modules/system/boot/loader/grub/memtest.nix
+++ b/nixos/modules/system/boot/loader/grub/memtest.nix
@@ -65,7 +65,7 @@ in
 
   config = mkIf cfg.enable {
     boot.loader.grub.extraEntries = ''
-      menuentry "Memtest86+" {
+      menuentry "Memtest86+" --class memtest {
         linux @bootRoot@/memtest.bin ${toString cfg.params}
       }
     '';
