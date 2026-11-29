From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linux/common-config: Don't force KERNEL_UNCOMPRESSED for riscv
Date: Sun, 29 Nov 2026 01:16:08 +0000
Message-ID: <594828.patch.aa89971e57a3@nixpkgs.nixlore.dev>
In-Reply-To: <594828@nixpkgs.nixlore.dev>
References: <594828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594828/commits/aa89971e57a313a66c14bc50eff2a97c6b6e13e1
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the "make install" KBUILD_IMAGE problem is fixed in Nixpkgs,
the kernel build now picks which compression to use based on target, not
the config. The riscv arch now joins the 32 bit -> xz, 64 bit -> zstd
pattern.

Note that this does *not* mean the default kernel build makes Image.zst.
The default target is still Image.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 3d7e5a2159e6..166f4a40403e 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1146,15 +1146,14 @@ let
         # certificates when using single‐module certificates.
         LOG_BUF_SHIFT = freeform "20";
 
-        # The default target assumes uncompressed on RISC-V.
-        KERNEL_UNCOMPRESSED = lib.mkIf stdenv.hostPlatform.isRiscV yes;
-
         KERNEL_XZ = lib.mkIf (
-          with stdenv.hostPlatform; (isAarch32 || isMips || isPower || isS390 || isx86) && !useZstd
+          with stdenv.hostPlatform;
+          (isAarch32 || isMips || isPower || isS390 || isx86 || isRiscV32) && !useZstd
         ) yes;
 
         KERNEL_ZSTD = lib.mkIf (
-          with stdenv.hostPlatform; (isMips || isS390 || isx86 || isAarch64 || isLoongArch64) && useZstd
+          with stdenv.hostPlatform;
+          (isMips || isS390 || isx86 || isAarch64 || isLoongArch64 || isRiscV64) && useZstd
         ) yes;
 
         HID_BATTERY_STRENGTH = yes;
