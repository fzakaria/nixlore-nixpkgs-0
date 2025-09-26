From: "Nikita Shubin" <nikita.shubin@maquefel.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sd-image: add roundUpImage option
Date: Fri, 26 Sep 2025 12:13:11 +0000
Message-ID: <446332.patch.64e62a508d87@nixpkgs.nixlore.dev>
In-Reply-To: <446332@nixpkgs.nixlore.dev>
References: <446332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446332/commits/64e62a508d87f9c6c1abd874d972f4e45076417e
X-GitHub-Login: maquefel2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add roundUpImage options to round up image size to nearest power of 2 if
desired. This is usefull to provide image directly to QEMU via:

-drive if=sd,index=0,file=${sd}/sd-image/${config.image.baseName}.img,format=raw

Otherwise QEMU complains about image size:

qemu-system-riscv64: Invalid SD card size: 1.87 GiB
SD card size has to be a power of 2, e.g. 2 GiB.
You can resize disk images with 'qemu-img resize <imagefile> <new-size>'
(note that this will lose data if you make the image smaller than it currently is).
---
 nixos/modules/installer/sd-card/sd-image.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index 7a2e271c4dde..043b4f4f0e7d 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -190,6 +190,15 @@ in
         If overriding fileSystems."/" then you should to set this to the root mount + /nix-path-registration
       '';
     };
+
+    roundUpImage = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether the SD image should be rounded up to nearest power of two.
+        Can be used to feed result directly to QEMU.
+      '';
+    };
   };
 
   config = {
@@ -228,6 +237,7 @@ in
         libfaketime,
         util-linux,
         zstd,
+        bc,
       }:
       stdenv.mkDerivation {
         name = config.image.fileName;
@@ -239,9 +249,10 @@ in
           mtools
           util-linux
         ]
-        ++ lib.optional config.sdImage.compressImage zstd;
+        ++ lib.optional config.sdImage.compressImage zstd
+        ++ lib.optional config.sdImage.roundUpImage bc;
 
-        inherit (config.sdImage) compressImage;
+        inherit (config.sdImage) compressImage roundUpImage;
 
         buildCommand = ''
           mkdir -p $out/nix-support $out/sd-image
@@ -313,6 +324,11 @@ in
 
           ${config.sdImage.postBuildCommands}
 
+          if test -n "$roundUpImage"; then
+              roundedUpSize=$(echo "x=l($imageSize)/l(2); scale=0; 2^((x+0.5)/1)" | bc -l;)
+              truncate -s $roundedUpSize $img
+          fi
+
           if test -n "$compressImage"; then
               zstd -T$NIX_BUILD_CORES --rm $img
           fi
