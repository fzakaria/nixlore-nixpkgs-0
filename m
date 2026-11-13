From: "David Vornholt" <david@vornholt.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] udisks: use exfatprogs for exFAT tools
Date: Fri, 13 Nov 2026 14:01:05 +0000
Message-ID: <587692.patch.c23586d61eee@nixpkgs.nixlore.dev>
In-Reply-To: <587692@nixpkgs.nixlore.dev>
References: <587692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587692/commits/c23586d61eee435e5397154094e226197193c0d7
X-GitHub-Login: davidvornholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udisks 2.11 sets exFAT labels through libblockdev 3, which runs
tune.exfat. Only exfatprogs provides tune.exfat; the FUSE-based exfat
package that udisks used so far does not, so setting an exFAT label
failed with "executable tune.exfat not found". exfatprogs also
provides mkfs.exfat and fsck.exfat, which libblockdev uses to format
and check exFAT.

Mounting is unaffected: libmount looks for mount helpers such as
mount.exfat in its configured helper directories, not in udisksd's
PATH.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ud/udisks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ud/udisks/package.nix b/pkgs/by-name/ud/udisks/package.nix
index e62fee1b6f25..515d5d253332 100644
--- a/pkgs/by-name/ud/udisks/package.nix
+++ b/pkgs/by-name/ud/udisks/package.nix
@@ -31,7 +31,7 @@
   dosfstools,
   e2fsprogs,
   btrfs-progs,
-  exfat,
+  exfatprogs,
   nilfs-utils,
   ntfs3g,
   nixosTests,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
         coreutils
         dosfstools
         e2fsprogs
-        exfat
+        exfatprogs
         f2fs-tools
         nilfs-utils
         xfsprogs
