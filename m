From: =?utf-8?q?Andr=C3=A9_Kugland?= <kugland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pd-else: 1.0-rc13 -> 1.0-rc14
Date: Sat, 07 Nov 2026 03:15:11 +0000
Message-ID: <584257.patch.c794ea129243@nixpkgs.nixlore.dev>
In-Reply-To: <584257@nixpkgs.nixlore.dev>
References: <584257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584257/commits/c794ea129243c61b5913fd8fdd6cb81c879f91e5
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/porres/pd-else/releases/tag/v.1.0-rc14

This release fixes the build failure against puredata >= 0.56
(glist_findrtext was renamed to glist_getrtext), so drop the
unconditional `broken = true` and restore the original Darwin-only
`broken`.

Also rework postFixup. It ran patchelf --set-interpreter on every
executable file, but the externals are shared objects without an
interpreter, so patchelf failed on all of them (and on the patches
and other non-ELF files that have the executable bit set) before it
ever reached --set-rpath. It never changed anything for the
externals, which find their libraries through the RUNPATH set at link
time.

The only files that really needed patching are the prebuilt tkdnd
libraries bundled with ELSE, which need libXcursor (and libXext on
aarch64) and were left unresolved. Run autoPatchelf on that directory
only, so the externals keep their RUNPATH, and add the two libraries
as inputs.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/pd/pd-else/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pd/pd-else/package.nix b/pkgs/by-name/pd/pd-else/package.nix
index ac92a1e32e74..7d1e9c4d7181 100644
--- a/pkgs/by-name/pd/pd-else/package.nix
+++ b/pkgs/by-name/pd/pd-else/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  autoPatchelfHook,
   puredata,
   pkg-config,
   cmake,
@@ -11,20 +12,23 @@
   opusfile,
   ffmpeg,
   zlib,
+  libxcursor,
+  libxext,
 }:
 
 stdenv.mkDerivation rec {
   pname = "pd-else";
-  version = "1.0-rc13";
+  version = "1.0-rc14";
 
   src = fetchFromGitHub {
     owner = "porres";
     repo = "pd-else";
     tag = "v.${version}";
-    hash = "sha256-WebjdozcFup2xk3cS9LPTiA6m0l1sR6sj3hHlt6ScfU=";
+    hash = "sha256-F4pMBw/Ps11pPBfaIS9SNUoTls5TR0+s/PjQotKuHpQ=";
   };
 
   nativeBuildInputs = [
+    autoPatchelfHook
     pkg-config
     cmake
   ];
@@ -37,6 +41,8 @@ stdenv.mkDerivation rec {
     opusfile
     ffmpeg
     zlib
+    libxcursor
+    libxext
   ];
 
   # Set up Pure Data headers and configure with system libraries
@@ -61,9 +67,12 @@ stdenv.mkDerivation rec {
     rm -rf $out/include/ $out/lib/
   '';
 
+  # Only the prebuilt tkdnd libraries bundled with ELSE need patching. The
+  # externals are linked here and already get a correct RUNPATH.
+  dontAutoPatchelf = true;
+
   postFixup = ''
-    interpreter=$(cat $NIX_CC/nix-support/dynamic-linker)
-    find $out -type f -executable -exec patchelf --set-interpreter "$interpreter" --set-rpath ${lib.makeLibraryPath buildInputs} {} \;
+    autoPatchelf $out/else/tkdnd
   '';
 
   meta = {
@@ -76,9 +85,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/porres/pd-else";
     license = lib.licenses.wtfpl;
     platforms = lib.platforms.unix;
-    # pd-else 1.0-rc13 doesn't build against puredata >= 0.56: pdlua.c calls
-    # glist_findrtext, which was renamed to glist_getrtext. Fixed in 1.0-rc14.
-    broken = true;
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = [ lib.maintainers.kugland ];
   };
 }
