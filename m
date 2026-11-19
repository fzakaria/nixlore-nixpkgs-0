From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xemu: use configureFlags directly, remove redundant substituteInPlace
Date: Thu, 19 Nov 2026 00:07:01 +0000
Message-ID: <590169.patch.8c58a00fed97@nixpkgs.nixlore.dev>
In-Reply-To: <590169@nixpkgs.nixlore.dev>
References: <590169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590169/commits/8c58a00fed9718679f2783df30fdfdc564124a3a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With __structuredAttrs we can handle spaces in flags directly.

The substituteInPlace doesn't substitute anything.
---
 pkgs/by-name/xe/xemu/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index f96b323a728d..dce4ce9abf6b 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -106,10 +106,12 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-strip"
     "--target-list=i386-softmmu"
     "--disable-werror"
+    "--extra-cflags=-DXBOX=1 -Wno-error=redundant-decls"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # As seen in the official build script ($src/build.sh)
     "--disable-cocoa"
+    "-Wno-implicit-function-declaration"
   ];
 
   buildFlags = [ "qemu-system-i386" ];
@@ -134,12 +136,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   preConfigure = ''
-    configureFlagsArray+=("--extra-cflags=-DXBOX=1 -Wno-error=redundant-decls")
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    configureFlagsArray+=("-Wno-implicit-function-declaration")
-  ''
-  + ''
     # When the data below can't be obtained through git, the build process tries
     # to run `XEMU_COMMIT=$(cat XEMU_COMMIT)` (and similar)
     echo '${finalAttrs.version}' > XEMU_VERSION
@@ -147,7 +143,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild = ''
     cd build
-    substituteInPlace ./build.ninja --replace /usr/bin/env $(which env)
   '';
 
   postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
