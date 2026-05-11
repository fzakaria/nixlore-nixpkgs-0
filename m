From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gcc: always apply Darwin patches for Darwin targets
Date: Mon, 11 May 2026 16:01:14 +0000
Message-ID: <519065.patch.86000ef8609b@nixpkgs.nixlore.dev>
In-Reply-To: <519065@nixpkgs.nixlore.dev>
References: <519065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519065/commits/86000ef8609bc0a28930716c08b6d3da088ed039
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream issue was fixed, the branch has changes relevant to
`x86_64-darwin` too, and you don’t really want to target Darwin
without these patches.

We reorder the deployment target patch after the patches, as they touch
the same file, and apply it on AArch64 for all versions (but for Darwin
targets rather than hosts, which should be the relevant case anyway).
---
 .../patches/14/libgcc-darwin-detection.patch  | 10 +++---
 .../patches/15/libgcc-darwin-detection.patch  | 12 -------
 .../compilers/gcc/patches/default.nix         | 33 +++----------------
 3 files changed, 9 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/development/compilers/gcc/patches/15/libgcc-darwin-detection.patch

diff --git a/pkgs/development/compilers/gcc/patches/14/libgcc-darwin-detection.patch b/pkgs/development/compilers/gcc/patches/14/libgcc-darwin-detection.patch
index c08706e8097f..810d8e6f69a1 100644
--- a/pkgs/development/compilers/gcc/patches/14/libgcc-darwin-detection.patch
+++ b/pkgs/development/compilers/gcc/patches/14/libgcc-darwin-detection.patch
@@ -1,11 +1,9 @@
-diff --git a/libgcc/config.host b/libgcc/config.host
-index 7332903704..27a8b5bedb 100644
 --- a/libgcc/config.host
 +++ b/libgcc/config.host
-@@ -236,7 +236,7 @@
-   esac
-   tmake_file="$tmake_file t-slibgcc-darwin"
-   case ${host} in
+@@ -239,7 +239,7 @@ case ${host} in
+     x86_64-*-darwin2[0-2]*)
+       tmake_file="t-darwin-min-11 t-darwin-libgccs1 $tmake_file"
+       ;;
 -    *-*-darwin2*)
 +    *-*-darwin2* | *-*-darwin)
        tmake_file="t-darwin-min-11 $tmake_file"
diff --git a/pkgs/development/compilers/gcc/patches/15/libgcc-darwin-detection.patch b/pkgs/development/compilers/gcc/patches/15/libgcc-darwin-detection.patch
deleted file mode 100644
index 41e1c4c89869..000000000000
--- a/pkgs/development/compilers/gcc/patches/15/libgcc-darwin-detection.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/libgcc/config.host
-+++ b/libgcc/config.host
-@@ -239,8 +239,8 @@ case ${host} in
-     x86_64-*-darwin2[0-2]*)
-       tmake_file="t-darwin-min-11 t-darwin-libgccs1 $tmake_file"
-       ;;
--    *-*-darwin2*)
--      tmake_file="t-darwin-min-11 $tmake_file"
-+    *-*-darwin2* | *-*-darwin)
-+      tmake_file="t-darwin-min-11 t-darwin-libgccs1 $tmake_file"
-       ;;
-     *-*-darwin1[89]*)
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index e6d1bba5d25d..7ae688aef085 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -35,12 +35,6 @@ let
   is14 = majorVersion == "14";
   is13 = majorVersion == "13";
 
-  # We only apply these patches when building a native toolchain for
-  # aarch64-darwin, as it breaks building a foreign one:
-  # https://github.com/iains/gcc-12-branch/issues/18
-  canApplyIainsDarwinPatches =
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 && buildIsHost && hostIsTarget;
-
   inherit (lib) optionals optional;
 in
 
@@ -108,7 +102,7 @@ optionals noSysDirs (
 # Needed to build llvm-18 and later
 # See https://github.com/NixOS/nixpkgs/pull/354107/commits/2de1b4b14e17f42ba8b4bf43a29347c91511e008
 ++ optional (!atLeast14) ./cfi_startproc-reorder-label-09-1.diff
-++ optional (atLeast14 && !canApplyIainsDarwinPatches) ./cfi_startproc-reorder-label-14-1.diff
+++ optional (atLeast14 && !stdenv.targetPlatform.isDarwin) ./cfi_startproc-reorder-label-14-1.diff
 # c++tools: Don't check --enable-default-pie.
 # --enable-default-pie breaks bootstrap gcc otherwise, because libiberty.a is not found
 ++ optional (is14 || is15) ./c++tools-dont-check-enable-default-pie.patch
@@ -117,13 +111,6 @@ optionals noSysDirs (
 
 ## Darwin
 
-# Fixes detection of Darwin on x86_64-darwin and aarch64-darwin. Otherwise, GCC uses a deployment target of 10.5, which crashes ld64.
-++ optional (
-  # this one would conflict with gcc-14-darwin-aarch64-support.patch
-  is14 && stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
-) ../patches/14/libgcc-darwin-detection.patch
-++ optional (atLeast15 && stdenv.hostPlatform.isDarwin) ../patches/15/libgcc-darwin-detection.patch
-
 # Fix libgcc_s.1.dylib build on Darwin 11+ by not reexporting unwind symbols that don't exist
 ++ optional (
   atLeast15 && stdenv.hostPlatform.isDarwin
@@ -132,7 +119,7 @@ optionals noSysDirs (
 # Here we apply patches by Iains (https://github.com/iains)
 # GitHub's "compare" API produces unstable diffs, so we resort to reusing
 # diffs from the Homebrew repo.
-++ optionals canApplyIainsDarwinPatches (
+++ optionals stdenv.targetPlatform.isDarwin (
   {
     "15" = [
       # Patches from https://github.com/iains/gcc-15-branch/compare/releases/gcc-15..gcc-15.1-darwin-rc1
@@ -165,20 +152,10 @@ optionals noSysDirs (
   .${majorVersion} or [ ]
 )
 
-# Use absolute path in GNAT dylib install names on Darwin
-++ optionals (stdenv.hostPlatform.isDarwin && langAda) (
-  {
-    "15" = [ ../patches/14/gnat-darwin-dylib-install-name-14.patch ];
-    "14" = [ ../patches/14/gnat-darwin-dylib-install-name-14.patch ];
-    # After the Iains patch, GCC 13 and 14 share the same patch.
-    "13" = [ ../patches/14/gnat-darwin-dylib-install-name-14.patch ];
-  }
-  .${majorVersion} or [ ]
-)
-
+# Fixes detection of Darwin deployment target.
 ++ optional (
-  langAda && is13 && canApplyIainsDarwinPatches
-) ./13/gnat13-aarch64-darwin-trampoline.patch
+  atLeast14 && stdenv.targetPlatform.isDarwin
+) ../patches/14/libgcc-darwin-detection.patch
 
 ++ optional (targetPlatform.isWindows || targetPlatform.isCygwin) (fetchpatch {
   name = "libstdc-fix-compilation-in-freestanding-win32.patch";
