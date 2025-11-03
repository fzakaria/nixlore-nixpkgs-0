From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sshfs-fuse: {2.10, 3.7.3} -> 3.7.5
Date: Mon, 03 Nov 2025 23:25:37 +0000
Message-ID: <458276.patch.e632fa9358ed@nixpkgs.nixlore.dev>
In-Reply-To: <458276@nixpkgs.nixlore.dev>
References: <458276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458276/commits/e632fa9358ed30cffc398a267d5931c928cf2d96
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshfs-fuse/common.nix         |  8 ++---
 .../ss/sshfs-fuse/fix-fuse-darwin-h.patch     | 14 ---------
 pkgs/by-name/ss/sshfs-fuse/package.nix        | 31 +++----------------
 3 files changed, 9 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/ss/sshfs-fuse/fix-fuse-darwin-h.patch

diff --git a/pkgs/by-name/ss/sshfs-fuse/common.nix b/pkgs/by-name/ss/sshfs-fuse/common.nix
index 66bce241a6bd..1689c9276fe6 100644
--- a/pkgs/by-name/ss/sshfs-fuse/common.nix
+++ b/pkgs/by-name/ss/sshfs-fuse/common.nix
@@ -1,6 +1,6 @@
 {
   version,
-  sha256,
+  hash,
   platforms,
   patches ? [ ],
 }:
@@ -23,7 +23,7 @@
 }:
 
 let
-  fuse = if stdenv.hostPlatform.isDarwin then macfuse-stubs else fuse3;
+  fuse = if stdenv.hostPlatform.isDarwin then macfuse-stubs.override { isFuse3 = true; } else fuse3;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sshfs-fuse";
@@ -32,8 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libfuse";
     repo = "sshfs";
-    rev = "sshfs-${finalAttrs.version}";
-    inherit sha256;
+    tag = "sshfs-${finalAttrs.version}";
+    inherit hash;
   };
 
   inherit patches;
diff --git a/pkgs/by-name/ss/sshfs-fuse/fix-fuse-darwin-h.patch b/pkgs/by-name/ss/sshfs-fuse/fix-fuse-darwin-h.patch
deleted file mode 100644
index 045cc0e61f33..000000000000
--- a/pkgs/by-name/ss/sshfs-fuse/fix-fuse-darwin-h.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/sshfs.c b/sshfs.c
-index 97eaf06..d442577 100644
---- a/sshfs.c
-+++ b/sshfs.c
-@@ -14,9 +14,6 @@
- #if !defined(__CYGWIN__)
- #include <fuse_lowlevel.h>
- #endif
--#ifdef __APPLE__
--#  include <fuse_darwin.h>
--#endif
- #include <assert.h>
- #include <stdio.h>
- #include <stdlib.h>
diff --git a/pkgs/by-name/ss/sshfs-fuse/package.nix b/pkgs/by-name/ss/sshfs-fuse/package.nix
index b6cb28aa46fc..54c2dab96c8e 100644
--- a/pkgs/by-name/ss/sshfs-fuse/package.nix
+++ b/pkgs/by-name/ss/sshfs-fuse/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   callPackage,
   fetchpatch,
 }:
@@ -8,28 +7,8 @@
 let
   mkSSHFS = args: callPackage (import ./common.nix args) { };
 in
-if stdenv.hostPlatform.isDarwin then
-  mkSSHFS {
-    version = "2.10"; # macFUSE isn't yet compatible with libfuse 3.x
-    sha256 = "1dmw4kx6vyawcywiv8drrajnam0m29mxfswcp4209qafzx3mjlp1";
-    patches = [
-      # remove reference to fuse_darwin.h which doens't exist on recent macFUSE
-      ./fix-fuse-darwin-h.patch
-
-      # From https://github.com/libfuse/sshfs/pull/185:
-      # > With this patch, setting I/O size to a reasonable large value, will
-      # > result in much improved performance, e.g.: -o iosize=1048576
-      (fetchpatch {
-        name = "fix-configurable-blksize.patch";
-        url = "https://github.com/libfuse/sshfs/commit/667cf34622e2e873db776791df275c7a582d6295.patch";
-        sha256 = "0d65lawd2g2aisk1rw2vl65dgxywf4vqgv765n9zj9zysyya8a54";
-      })
-    ];
-    platforms = lib.platforms.darwin;
-  }
-else
-  mkSSHFS {
-    version = "3.7.3";
-    sha256 = "0s2hilqixjmv4y8n67zaq374sgnbscp95lgz5ignp69g3p1vmhwz";
-    platforms = lib.platforms.linux;
-  }
+mkSSHFS {
+  version = "3.7.5";
+  hash = "sha256-6SFjYYWx+p9tZQ670nbjbPtH/QvCAGCB0YwkaQbKIqA=";
+  platforms = lib.platforms.darwin ++ lib.platforms.linux;
+}
