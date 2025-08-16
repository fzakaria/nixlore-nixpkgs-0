From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/make-btrfs-fs: replace fakeroot with unshare
Date: Sat, 16 Aug 2025 01:54:18 +0000
Message-ID: <434122.patch.a23bd0e8b81e@nixpkgs.nixlore.dev>
In-Reply-To: <434122@nixpkgs.nixlore.dev>
References: <434122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434122/commits/a23bd0e8b81e0828bb2812376165473c68fc7e58
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 6.10.1 of `btrfs-progs` reworked the implementation of the `-r`
option in `mkfs.btrfs`. Prior to this version, the file system produced
by `make-btrfs-fs` was owned by root due to the use of `fakeroot`.
However, the changes made to the `-r` option are incompatible with
`fakeroot`, so the resulting file system is generally not owned by root.

The aforementioned version of `btrfs-progs` was introduced to nixpkgs in
August 2024, and affects the current implementation of `make-btrfs-fs`.

There is a  bug report in `fakeroot` tracking this issue:
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1081976

The resulting file system not being owned by root can cause errors when
attempting to boot, as documented here:
https://github.com/NixOS/nixpkgs/issues/401263

By switching to `unshare`, with `--map-root-user`, the original
behaviour whereby the file system is owned by root is preserved.
---
 nixos/lib/make-btrfs-fs.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/make-btrfs-fs.nix b/nixos/lib/make-btrfs-fs.nix
index 1f3e821a405d..97b519dcf1cc 100644
--- a/nixos/lib/make-btrfs-fs.nix
+++ b/nixos/lib/make-btrfs-fs.nix
@@ -18,7 +18,7 @@
   uuid ? "44444444-4444-4444-8888-888888888888",
   btrfs-progs,
   libfaketime,
-  fakeroot,
+  util-linux,
 }:
 
 let
@@ -30,7 +30,7 @@ pkgs.stdenv.mkDerivation {
   nativeBuildInputs = [
     btrfs-progs
     libfaketime
-    fakeroot
+    util-linux
   ]
   ++ lib.optional compressImage zstd;
 
@@ -58,7 +58,7 @@ pkgs.stdenv.mkDerivation {
     cp ${sdClosureInfo}/registration ./rootImage/nix-path-registration
 
     touch $img
-    faketime -f "1970-01-01 00:00:01" fakeroot mkfs.btrfs -L ${volumeLabel} -U ${uuid} -r ./rootImage --shrink $img
+    faketime -f "1970-01-01 00:00:01" unshare --map-root-user mkfs.btrfs -L ${volumeLabel} -U ${uuid} -r ./rootImage --shrink $img
 
     if ! btrfs check $img; then
       echo "--- 'btrfs check' failed for BTRFS image ---"
