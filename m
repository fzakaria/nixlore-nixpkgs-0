From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libguestfs: restore FUSE support with fuse3
Date: Fri, 30 Oct 2026 16:01:33 +0000
Message-ID: <581034.patch.4c26999878a0@nixpkgs.nixlore.dev>
In-Reply-To: <581034@nixpkgs.nixlore.dev>
References: <581034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581034/commits/4c26999878a06099293273462bb711a145269a87
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the Debian 1:1.56.2-5 FUSE 3 compatibility patch and depend on fuse3 to restore guestmount and local filesystem mounting after FUSE 2 support was removed.

Use fusermount3 for guestunmount.

openSUSE also carries a different downstream patch for FUSE 3 support.

Upstream issue: https://github.com/libguestfs/libguestfs/issues/227

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/li/libguestfs/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index 01c0607c2b61..b2cf12097e50 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   autoreconfHook,
   makeWrapper,
@@ -20,6 +21,7 @@
   libcap_ng,
   libconfig,
   systemdLibs,
+  fuse3,
   yajl,
   libvirt,
   hivex,
@@ -88,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     libcap_ng
     libconfig
     systemdLibs
+    fuse3
     yajl
     libvirt
     gmp
@@ -110,6 +113,12 @@ stdenv.mkDerivation (finalAttrs: {
   prePatch = ''
     patchShebangs .
   '';
+
+  postPatch = ''
+    # Use the FUSE 3 unmount helper instead of relying on FUSE 2 being installed.
+    substituteInPlace fuse/guestunmount.c --replace-fail fusermount fusermount3
+  '';
+
   configureFlags = [
     "--enable-daemon"
     "--enable-install-daemon"
@@ -124,6 +133,11 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!javaSupport) [ "--without-java" ];
 
   patches = [
+    (fetchpatch {
+      name = "libguestfs-fuse3.patch";
+      url = "https://salsa.debian.org/libvirt-team/libguestfs/-/raw/debian/1%251.56.2-5/debian/patches/Add-FUSE-3-support.patch";
+      hash = "sha256-kbOG80ewMgB03KmUxqBKZ0Ekz292zYD5qsa5n2ZuocE=";
+    })
     ./libguestfs-syms.patch
     # Fixes PERL Sys-Guestfs build failure
     ./Revert-perl-Pass-CFLAGS-through-extra_linker_flags.patch
