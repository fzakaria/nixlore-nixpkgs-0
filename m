From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse{,3}: fix build for FreeBSD
Date: Wed, 10 Dec 2025 16:23:24 +0000
Message-ID: <469637.patch.afa857ca5cc1@nixpkgs.nixlore.dev>
In-Reply-To: <469637@nixpkgs.nixlore.dev>
References: <469637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469637/commits/afa857ca5cc1ac73ba6910499417c223bd527ca9
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/fuse/common.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
index 726032f36d26..ff039cdbc605 100644
--- a/pkgs/os-specific/linux/fuse/common.nix
+++ b/pkgs/os-specific/linux/fuse/common.nix
@@ -9,6 +9,7 @@
   util-linux,
   gettext,
   shadow,
+  freebsd,
   meson,
   ninja,
   pkg-config,
@@ -19,6 +20,7 @@
 
 let
   isFuse3 = lib.hasPrefix "3" version;
+  suPkg = if stdenv.hostPlatform.isFreeBSD then freebsd.su else shadow.su;
 in
 stdenv.mkDerivation rec {
   pname = "fuse";
@@ -68,13 +70,17 @@ stdenv.mkDerivation rec {
         gettext
       ];
 
-  outputs = [
+  outputs = lib.optionals stdenv.hostPlatform.isLinux [
     "bin"
+  ]
+  ++ [
     "out"
     "dev"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     "man"
   ]
-  ++ lib.optional isFuse3 "udev";
+  ++ lib.optional (isFuse3 && stdenv.hostPlatform.isLinux) "udev";
 
   mesonFlags = lib.optionals isFuse3 [
     "-Dudevrulesdir=/udev/rules.d"
@@ -86,7 +92,12 @@ stdenv.mkDerivation rec {
   # Ensure that FUSE calls the setuid wrapper, not
   # $out/bin/fusermount. It falls back to calling fusermount in
   # $PATH, so it should also work on non-NixOS systems.
-  env.NIX_CFLAGS_COMPILE = ''-DFUSERMOUNT_DIR="/run/wrappers/bin"'';
+  env = {
+    NIX_CFLAGS_COMPILE = ''-DFUSERMOUNT_DIR="/run/wrappers/bin"'';
+  } // lib.optionalAttrs (!isFuse3 && !stdenv.hostPlatform.isLinux) {
+    # symbol version def file is linux-only I think
+    NIX_LDFLAGS = "--undefined-version";
+  };
 
   preConfigure = ''
     substituteInPlace lib/mount_util.c \
@@ -105,7 +116,7 @@ stdenv.mkDerivation rec {
     # This is for `setuid=`, and needs root permission anyway.
     # No need to use the SUID wrapper.
     substituteInPlace util/mount.fuse.c \
-      --replace-fail '"su"' '"${lib.getBin shadow.su}/bin/su"'
+      --replace-fail '"su"' '"${lib.getBin suPkg}/bin/su"'
   '';
 
   # v2: no tests, v3: all tests get skipped in a sandbox
@@ -114,7 +125,7 @@ stdenv.mkDerivation rec {
 
   # Drop `/etc/fuse.conf` because it is a no-op config and
   # would conflict with our fuse module.
-  postInstall = lib.optionalString isFuse3 ''
+  postInstall = lib.optionalString (isFuse3 && stdenv.hostPlatform.isLinux) ''
     rm $out/etc/fuse.conf
     mkdir $udev
     mv $out/etc $udev
@@ -135,7 +146,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/libfuse/libfuse";
     changelog = "https://github.com/libfuse/libfuse/releases/tag/fuse-${version}";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
     license = with lib.licenses; [
       gpl2Only
       lgpl21Only
