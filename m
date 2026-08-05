From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.openafs: fix xz options for CONFIG_MODULE_DECOMPRESS
Date: Wed, 05 Aug 2026 06:00:15 +0000
Message-ID: <549401.patch.789d1774332c@nixpkgs.nixlore.dev>
In-Reply-To: <549401@nixpkgs.nixlore.dev>
References: <549401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549401/commits/789d1774332c8f7b1913c81e74e4c8fbb77f5680
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux kernel with CONFIG_MODULE_DECOMPRESS=y (#546157)
decompresses modules with a stripped-down version of XZ Embedded
lacking support for CRC64 and dictionaries larger than 1 MiB, leading
to “insmod: ERROR: could not insert module …/libafs.ko.xz: Invalid
parameters” from insmod and “decompression failed with status 6” in
the kernel log.

Switch to xz --check=crc32 --lzma2=dict=1MiB, as used in
linux/scripts/Makefile.modinst.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/op/openafs/module.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index d9c455f5db41..5d24b452d580 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p ${modDestDir}
     cp src/libafs/MODLOAD-*/libafs-${kernel.modDirVersion}.* ${modDestDir}/libafs.ko
-    xz -f ${modDestDir}/libafs.ko
+    xz --check=crc32 --lzma2=dict=1MiB -f ${modDestDir}/libafs.ko
   '';
 
   meta = {
