From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grub2: fix cross-musl build and avoid leaking build bash
Date: Wed, 25 Nov 2026 11:46:58 +0000
Message-ID: <593013.patch.03044d24a693@nixpkgs.nixlore.dev>
In-Reply-To: <593013@nixpkgs.nixlore.dev>
References: <593013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593013/commits/03044d24a693a4eec7c5893dc4e5421622a279cf
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grub2/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
index b6843569ccfa..f57fd4acb254 100644
--- a/pkgs/by-name/gr/grub2/package.nix
+++ b/pkgs/by-name/gr/grub2/package.nix
@@ -259,7 +259,7 @@ stdenv.mkDerivation rec {
 
     ./bootstrap --no-git --gnulib-srcdir=${gnulib}
 
-    substituteInPlace ./configure --replace-fail '/usr/share/fonts' '${unifont}/share/fonts'
+    substituteInPlace ./configure --replace-fail '/usr/share/fonts' '${buildPackages.unifont}/share/fonts'
   ''
   # build-grub-mkfont is built & run during build, need to find freetype for buildPlatform
   + lib.optionalString (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) ''
@@ -271,7 +271,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--enable-grub-mount" # dep of os-prober
   ]
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+  ++ lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
     # grub doesn't do cross-compilation as usual and tries to use unprefixed
     # tools to target the host. Provide toolchain information explicitly for
     # cross builds.
@@ -283,6 +283,8 @@ stdenv.mkDerivation rec {
     "TARGET_RANLIB=${stdenv.cc.targetPrefix}ranlib"
     "TARGET_STRIP=${stdenv.cc.targetPrefix}strip"
   ]
+  # gnulib's getopt-cdefs.h includes <sys/cdefs.h>, whose musl compat header emits a #warning
+  ++ lib.optional stdenv.hostPlatform.isMusl "--disable-werror"
   ++ lib.optional zfsSupport "--enable-libzfs"
   ++ lib.optionals efiSupport [
     "--with-platform=efi"
@@ -326,6 +328,9 @@ stdenv.mkDerivation rec {
 
     patchShebangs $out/lib/grub/*/modinfo.sh
     sed -i $out/lib/grub/*/modinfo.sh -e "/grub_target_cppflags=/ s|'.*'|' '|"
+  ''
+  + lib.optionalString (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) ''
+    sed -i "1s|^#!.*|#!${runtimeShell}|" $out/lib/grub/*/modinfo.sh
   '';
 
   passthru.tests =
