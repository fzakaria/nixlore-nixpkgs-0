From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] partclone: enable more filesystems
Date: Fri, 13 Nov 2026 11:15:27 +0000
Message-ID: <587614.patch.563fee7e3757@nixpkgs.nixlore.dev>
In-Reply-To: <587614@nixpkgs.nixlore.dev>
References: <587614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587614/commits/563fee7e375735007bf2fa8d84ac74a727031dc3
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This more closely matches the upstream `--enable-all`,
other filesystems weren't enabled due to missing/broken
library packaging.
---
 pkgs/by-name/pa/partclone/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/partclone/package.nix b/pkgs/by-name/pa/partclone/package.nix
index 4e1569f98b55..dec96c8ddbc5 100644
--- a/pkgs/by-name/pa/partclone/package.nix
+++ b/pkgs/by-name/pa/partclone/package.nix
@@ -19,6 +19,7 @@
   zstd,
   versionCheckHook,
   nix-update-script,
+  fuse3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,15 +62,18 @@ stdenv.mkDerivation (finalAttrs: {
     liburcu
     libuuid
 
+    fuse3
     e2fsprogs
     ntfs3g
     nilfs-utils
   ];
 
   configureFlags = [
+    "--enable-fuse"
     "--enable-xfs"
     "--enable-extfs"
     "--enable-hfsp"
+    "--enable-apfs"
     "--enable-fat"
     "--enable-exfat"
     "--enable-ntfs"
