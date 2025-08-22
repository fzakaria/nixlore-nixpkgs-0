From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make ext4 images with more free inodes
Date: Fri, 22 Aug 2025 04:42:30 +0000
Message-ID: <435770.patch.1951ca55850c@nixpkgs.nixlore.dev>
In-Reply-To: <435770@nixpkgs.nixlore.dev>
References: <435770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435770/commits/1951ca55850cf585a25ab9616c4fc4a30e3787f0
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolves #435489
---
 nixos/lib/make-ext4-fs.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
index 7b48f3c60a94..6a641640db44 100644
--- a/nixos/lib/make-ext4-fs.nix
+++ b/nixos/lib/make-ext4-fs.nix
@@ -20,6 +20,8 @@
   libfaketime,
   perl,
   fakeroot,
+  # may need to be adjusted, depending on how many tiny files are in the disk image
+  inode_ratio ? 16000,
 }:
 
 let
@@ -78,7 +80,7 @@ pkgs.stdenv.mkDerivation {
 
     truncate -s $bytes $img
 
-    faketime -f "1970-01-01 00:00:01" fakeroot mkfs.ext4 -L ${volumeLabel} -U ${uuid} -d ./rootImage $img
+    faketime -f "1970-01-01 00:00:01" fakeroot mkfs.ext4 -i ${toString inode_ratio} -L ${volumeLabel} -U ${uuid} -d ./rootImage $img
 
     export EXT2FS_NO_MTAB_OK=yes
     # I have ended up with corrupted images sometimes, I suspect that happens when the build machine's disk gets full during the build.
@@ -101,6 +103,15 @@ pkgs.stdenv.mkDerivation {
 
     resize2fs $img $new_size
 
+    free_inodes=$(dumpe2fs -h $img | awk -F: '/Free inodes/{print $2}')
+    echo free inodes: $free_inodes
+
+    if [ $free_inodes -lt 500 ]; then
+      echo "free inode count low, image will likely fail to boot, decrease inode_ratio to fix"
+      echo "see https://github.com/NixOS/nixpkgs/issues/435489 for more details"
+      exit 1
+    fi
+
     if [ ${builtins.toString compressImage} ]; then
       echo "Compressing image"
       zstd -T$NIX_BUILD_CORES -v --no-progress ./$img -o $out
