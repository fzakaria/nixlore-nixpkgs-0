From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linux/common-config: Enable EFI_ZBOOT for riscv64
Date: Sun, 29 Nov 2026 01:16:09 +0000
Message-ID: <594828.patch.109fb5780c58@nixpkgs.nixlore.dev>
In-Reply-To: <594828@nixpkgs.nixlore.dev>
References: <594828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594828/commits/109fb5780c58246cc17076fec7e4f28118dda14d
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow building a compressed vmlinuz.efi kernel to save space on UEFI
systems.

Note that this does *not* mean the default kernel build makes
vmlinuz.efi. The default target is still Image.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 166f4a40403e..ca45c586648a 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1271,7 +1271,7 @@ let
         # Generic compression support for EFI payloads
         # Add new platforms only after they have been verified to build and boot.
         # This is unsupported on x86 due to a custom decompression mechanism.
-        EFI_ZBOOT = lib.mkIf stdenv.hostPlatform.isAarch64 yes;
+        EFI_ZBOOT = lib.mkIf (with stdenv.hostPlatform; isAarch64 || isRiscV64) yes;
 
         CGROUPS = yes; # used by systemd
         FHANDLE = yes; # used by systemd
