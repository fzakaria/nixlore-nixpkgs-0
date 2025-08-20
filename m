From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] kbd: do not compress by default
Date: Wed, 20 Aug 2025 18:39:19 +0000
Message-ID: <435351.patch.4049a3645f99@nixpkgs.nixlore.dev>
In-Reply-To: <435351@nixpkgs.nixlore.dev>
References: <435351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435351/commits/4049a3645f99f1e344d388e9afd730b8673e9063
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the dependency on bash.

Increases the binary size by 2.3MiB. However, with the 9MiB saved
by removing the excessive dictionary from cracklib (#429797), this still
results in a net reduction of the mandatory closure size.

Once kbd allows using the compression libraries instead of shelling out
to the binaries (github.com/legionus/kbd/issues/138) we can compress by
default again.

Add the package `kbdCompressed` for users that want to load custom
compressed fonts and keymaps. Alternatively, they can still uncompress
custom fonts and keymaps themselves and then call loadkeys/setfont on
it.
---
 pkgs/by-name/kb/kbd/package.nix | 25 +++++++++++++++++++------
 pkgs/top-level/all-packages.nix |  4 ++++
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
index ff4a1c3403fd..09d694330a2d 100644
--- a/pkgs/by-name/kb/kbd/package.nix
+++ b/pkgs/by-name/kb/kbd/package.nix
@@ -9,6 +9,7 @@
   check,
   pam,
   bash,
+  bashNonInteractive,
   coreutils,
   gzip,
   bzip2,
@@ -16,12 +17,15 @@
   zstd,
   gitUpdater,
   withVlock ? true,
+  compress ? false,
 }:
 
 stdenv.mkDerivation rec {
   pname = "kbd";
   version = "2.8.0";
 
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "mirror://kernel/linux/utils/kbd/${pname}-${version}.tar.xz";
     hash = "sha256-AfWAbafR009ZS3sqauGrIyFTRM8QZOjtzTqQ/vl3ahE=";
@@ -48,6 +52,9 @@ stdenv.mkDerivation rec {
   ++ lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
     "ac_cv_func_malloc_0_nonnull=yes"
     "ac_cv_func_realloc_0_nonnull=yes"
+  ]
+  ++ lib.optionals (!compress) [
+    "--disable-compress"
   ];
 
   patches = [
@@ -67,18 +74,19 @@ stdenv.mkDerivation rec {
     mv colemak/{en-latin9,colemak}.map
     popd
 
+    sed -i '
+      1i prefix:=$(vlock)
+      1i bindir := $(vlock)/bin' \
+      src/vlock/Makefile.in \
+      src/vlock/Makefile.am
+  ''
+  + lib.optionalString compress ''
     # Fix paths to decompressors. Trailing space to avoid replacing `xz` in `".xz"`.
     substituteInPlace src/libkbdfile/kbdfile.c \
       --replace-fail 'gzip '  '${gzip}/bin/gzip ' \
       --replace-fail 'bzip2 ' '${bzip2.bin}/bin/bzip2 ' \
       --replace-fail 'xz '    '${xz.bin}/bin/xz ' \
       --replace-fail 'zstd '  '${zstd.bin}/bin/zstd '
-
-    sed -i '
-      1i prefix:=$(vlock)
-      1i bindir := $(vlock)/bin' \
-      src/vlock/Makefile.in \
-      src/vlock/Makefile.am
   '';
 
   enableParallelBuilding = true;
@@ -105,6 +113,11 @@ stdenv.mkDerivation rec {
   ];
   strictDeps = true;
 
+  outputChecks.out.disallowedRequisites = lib.optionals (!compress) [
+    bash
+    bashNonInteractive
+  ];
+
   passthru.tests = {
     inherit (nixosTests) keymap kbd-setfont-decompress kbd-update-search-paths-patch;
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47117587a8c9..2b4ea089eabd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12544,6 +12544,10 @@ with pkgs;
 
   kbibtex = libsForQt5.callPackage ../applications/office/kbibtex { };
 
+  kbdCompressed = callPackage ../by-name/kb/kbd/package.nix {
+    compress = true;
+  };
+
   kexi = libsForQt5.callPackage ../applications/office/kexi { };
 
   kiwix = libsForQt5.callPackage ../applications/misc/kiwix { };
