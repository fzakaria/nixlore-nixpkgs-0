From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: Set PSTORE=y for EFI_VARS_PSTORE=y
Date: Wed, 29 Apr 2026 12:07:22 +0000
Message-ID: <514720.patch.77531197175f@nixpkgs.nixlore.dev>
In-Reply-To: <514720@nixpkgs.nixlore.dev>
References: <514720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514720/commits/77531197175f7530c1489ba70b16ad00ae28f205
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since EFI_VARS_PSTORE depends on PSTORE, also set PSTORE=y. Otherwise,
build of configfile fails on at least riscv64, where the defconfig does
not set CONFIG_PSTORE=y.

Note that this still doesn't fix isLoongArch64 [1], so the check is
still needed there.

[1]: https://github.com/NixOS/nixpkgs/pull/509871#issuecomment-4243527972
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 4761cdda962c..43804b9ecb99 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1237,6 +1237,7 @@ let
         EFI = lib.mkIf stdenv.hostPlatform.isEfi yes;
         EFI_STUB = yes; # EFI bootloader in the bzImage itself
         EFI_GENERIC_STUB_INITRD_CMDLINE_LOADER = whenOlder "6.2" yes; # initrd kernel parameter for EFI
+        PSTORE = yes;
         EFI_VARS_PSTORE = lib.mkIf (!stdenv.hostPlatform.isLoongArch64) yes;
 
         # Generic compression support for EFI payloads
