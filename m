From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fuse3: define alias for Darwin
Date: Sat, 07 Mar 2026 02:41:20 +0000
Message-ID: <497429.patch.f253e058ed12@nixpkgs.nixlore.dev>
In-Reply-To: <497429@nixpkgs.nixlore.dev>
References: <497429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497429/commits/f253e058ed128c092b18d65d7045f90619c91aea
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that macfuse-stubs supports fuse3, update the alias to use it on
Darwin. Also update sshfs-fuse to use the alias now that supports Darwin
and Linux.
---
 pkgs/by-name/ss/sshfs-fuse/common.nix | 8 ++------
 pkgs/top-level/all-packages.nix       | 2 +-
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ss/sshfs-fuse/common.nix b/pkgs/by-name/ss/sshfs-fuse/common.nix
index 1689c9276fe6..b5b1e5028de3 100644
--- a/pkgs/by-name/ss/sshfs-fuse/common.nix
+++ b/pkgs/by-name/ss/sshfs-fuse/common.nix
@@ -15,16 +15,12 @@
   docutils,
   makeWrapper,
   fuse3,
-  macfuse-stubs,
   glib,
   which,
   python3Packages,
   openssh,
 }:
 
-let
-  fuse = if stdenv.hostPlatform.isDarwin then macfuse-stubs.override { isFuse3 = true; } else fuse3;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sshfs-fuse";
   inherit version;
@@ -46,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
   buildInputs = [
-    fuse
+    fuse3
     glib
   ];
   nativeCheckInputs = [
@@ -75,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   checkPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     # The tests need fusermount:
     mkdir bin
-    cp ${fuse}/bin/fusermount3 bin/fusermount
+    cp ${fuse3}/bin/fusermount3 bin/fusermount
     export PATH=bin:$PATH
     # Can't access /dev/fuse within the sandbox: "FUSE kernel module does not seem to be loaded"
     substituteInPlace test/util.py --replace "/dev/fuse" "/dev/null"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de70e6f68661..e6e71b9b9d0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8616,7 +8616,7 @@ with pkgs;
   );
   fuse = fuse2;
   fuse2 = lowPrio (if stdenv.hostPlatform.isDarwin then macfuse-stubs else fusePackages.fuse_2);
-  fuse3 = fusePackages.fuse_3;
+  fuse3 = lowPrio (if stdenv.hostPlatform.isDarwin then macfuse-stubs.override { isFuse3 = true; } else fusePackages.fuse_3);
 
   gpm-ncurses = gpm.override { withNcurses = true; };
 
