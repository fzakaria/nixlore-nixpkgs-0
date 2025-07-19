From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] gccWithoutTargetLibc: enable langCC on mlibc platforms and autoreconf
Date: Sat, 19 Jul 2025 22:01:52 +0000
Message-ID: <426772.patch.b604b6a692c5@nixpkgs.nixlore.dev>
In-Reply-To: <426772@nixpkgs.nixlore.dev>
References: <426772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426772/commits/b604b6a692c5e15d3071be286d20d634d5b40309
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously gccWithoutTargetLibc was built with `langCC = false;`, which
meant stdenvNoLibc had C++ support when not cross compiling or when the
host platform toolchain is LLVM, but did not have C++ support when cross
compiling for a non-Darwin and non-LLVM host platform. This patch
enables langCC in gccWithoutTargetLibc for mlibc platforms, because
mlibc is written in C++. Sadly enabling this for musl doesn't work so
I've left a FIXME for someone else to look into it.

This patch also runs autoreconf for gccWithoutTargetLibc, which is
necessary to make libstdcxx disable link tests (which cannot be run
without a libc).

Co-Authored-By: Artturin <Artturin@artturin.com>
Co-Authored-By: Arsen Arsenović <arsen@aarsen.me>
---
 .../compilers/gcc/common/configure-flags.nix         |  5 +++++
 .../compilers/gcc/common/dependencies.nix            |  4 +++-
 .../compilers/gcc/common/pre-configure.nix           | 12 ++++++++++++
 pkgs/development/compilers/gcc/default.nix           |  2 ++
 pkgs/top-level/all-packages.nix                      |  8 +++++++-
 5 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 40a60265ad01..ff7099eb15de 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -83,6 +83,11 @@ let
           "--disable-libatomic" # requires libc
           "--disable-decimal-float" # requires libc
           "--disable-libmpx" # requires libc
+          "--disable-hosted-libstdcxx"
+          "--disable-libstdcxx-backtrace"
+          "--disable-linux-futex"
+          "--disable-libvtv"
+          "--disable-libitm"
         ]
         ++ lib.optionals crossMingw [
           "--with-headers=${lib.getDev libcCross}/include"
diff --git a/pkgs/development/compilers/gcc/common/dependencies.nix b/pkgs/development/compilers/gcc/common/dependencies.nix
index 38cbcc2682b1..c5229a69d207 100644
--- a/pkgs/development/compilers/gcc/common/dependencies.nix
+++ b/pkgs/development/compilers/gcc/common/dependencies.nix
@@ -8,6 +8,7 @@
   which,
   gettext,
   gnused,
+  autoconf269,
   patchelf,
   gmp,
   mpfr,
@@ -54,7 +55,8 @@ in
     ++ optionals langRust [ cargo ]
     # The builder relies on GNU sed (for instance, Darwin's `sed' fails with
     # "-i may not be used with stdin"), and `stdenvNative' doesn't provide it.
-    ++ optionals buildPlatform.isDarwin [ gnused ];
+    ++ optionals buildPlatform.isDarwin [ gnused ]
+    ++ optionals withoutTargetLibc [ autoconf269 ];
 
   # For building runtime libs
   # same for all gcc's
diff --git a/pkgs/development/compilers/gcc/common/pre-configure.nix b/pkgs/development/compilers/gcc/common/pre-configure.nix
index adf73fb84425..f94f5a30d5ef 100644
--- a/pkgs/development/compilers/gcc/common/pre-configure.nix
+++ b/pkgs/development/compilers/gcc/common/pre-configure.nix
@@ -54,6 +54,18 @@ lib.optionalString (hostPlatform.isSunOS && hostPlatform.is64bit) ''
   export STRIP='strip -x'
 ''
 
+# We need to reconfigure the build system when `withoutTargetLibc` is
+# set. This is because libstdcxx tries to run link tests, which we
+# can't do without a libc.
++ lib.optionalString withoutTargetLibc ''
+  for i in */configure.ac; do
+    pushd "$(dirname "$i")"
+    echo "Running autoreconf in $PWD"
+    autoconf -f
+    popd
+  done
+''
+
 # HACK: if host and target config are the same, but the platforms are
 # actually different we need to convince the configure script that it
 # is in fact building a cross compiler although it doesn't believe it.
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index a3d54f1b8525..ba263a3342ad 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -30,6 +30,7 @@
   which,
   patchelf,
   binutils,
+  autoconf269,
   isl ? null, # optional, for the Graphite optimization framework.
   zlib ? null,
   libucontext ? null,
@@ -137,6 +138,7 @@ let
     # inherit generated with 'nix eval --json --impure --expr "with import ./. {}; lib.attrNames (lib.functionArgs gcc${majorVersion}.cc.override)" | jq '.[]' --raw-output'
     inherit
       apple-sdk
+      autoconf269
       binutils
       buildPackages
       cargo
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e776fe97ca27..0ee13494bd4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5124,7 +5124,13 @@ with pkgs;
         isl = if !stdenv.hostPlatform.isDarwin then isl_0_20 else null;
 
         withoutTargetLibc = true;
-        langCC = false;
+        # Enable g++ for mlibc platforms, as mlibc is written in C++.
+        # FIXME: This would be enabled for all platforms but it seems to break
+        #        cross compiling for musl. It does work with mlibc.
+        #        Having no C++ support only when not using LLVM and cross
+        #        compiling is weird, especially because if either of those
+        #        are true, stdenvNoLibc will have C++ support.
+        langCC = stdenv.targetPlatform.isMlibc;
         libcCross = libc1;
         targetPackages.stdenv.cc.bintools = binutilsNoLibc;
         enableShared =
