From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] gcc: fix cygwin build
Date: Tue, 30 Sep 2025 16:23:52 +0000
Message-ID: <447520.patch.3fecfbba7078@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/3fecfbba707890723915deb8b5287aa9412a654a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/configure-flags.nix  | 10 +++++++-
 .../compilers/gcc/common/libgcc.nix           |  2 ++
 pkgs/development/compilers/gcc/default.nix    |  4 ++-
 .../gcc/patches/cygwin-allow-pic.patch        | 25 +++++++++++++++++++
 .../cygwin-remove-relative-w32api-paths.patch | 12 +++++++++
 .../compilers/gcc/patches/default.nix         |  5 ++++
 6 files changed, 56 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/gcc/patches/cygwin-allow-pic.patch
 create mode 100644 pkgs/development/compilers/gcc/patches/cygwin-remove-relative-w32api-paths.patch

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 98da0be6322e..15e5b8133cdd 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -176,7 +176,15 @@ let
       # We pick "/" path to effectively avoid sysroot offset and make it work
       # as a native case.
       # Darwin requires using the SDK as the sysroot for `SDKROOT` to work correctly.
-      "--with-build-sysroot=${if targetPlatform.isDarwin then apple-sdk.sdkroot else "/"}"
+      "--with-build-sysroot=${
+        if targetPlatform.isDarwin then
+          apple-sdk.sdkroot
+        else if buildPlatform.isCygwin then
+          # this avoids creating paths that start with //, which is a network path on cygwin
+          "/./"
+        else
+          "/"
+      }"
       # Same with the stdlibc++ headers embedded in the gcc output
       "--with-gxx-include-dir=${placeholder "out"}/include/c++/${version}/"
     ]
diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
index c9f6a7793344..7f790d3d1960 100644
--- a/pkgs/development/compilers/gcc/common/libgcc.nix
+++ b/pkgs/development/compilers/gcc/common/libgcc.nix
@@ -58,6 +58,8 @@ lib.pipe drv
           && !stdenv.targetPlatform.isPE
           && !langJit
           && !stdenv.hostPlatform.isDarwin
+          # $libgcc logic is currently hardcoded for .so
+          && !stdenv.hostPlatform.isCygwin
           && enableShared
           && !useLibgccFromTargetLibc;
 
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index f7a19a73673b..8f47dbca85dc 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -36,7 +36,9 @@
   libucontext ? null,
   gnat-bootstrap ? null,
   enableMultilib ? false,
-  enablePlugin ? (lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform), # Whether to support user-supplied plug-ins
+  enablePlugin ? (
+    lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform && !stdenv.hostPlatform.isPE
+  ), # Whether to support user-supplied plug-ins
   name ? "gcc",
   libcCross ? null,
   threadsCross ? { }, # for MinGW
diff --git a/pkgs/development/compilers/gcc/patches/cygwin-allow-pic.patch b/pkgs/development/compilers/gcc/patches/cygwin-allow-pic.patch
new file mode 100644
index 000000000000..fe5460285b44
--- /dev/null
+++ b/pkgs/development/compilers/gcc/patches/cygwin-allow-pic.patch
@@ -0,0 +1,25 @@
+diff --git a/libgcc/config/i386/w32-unwind.h b/libgcc/config/i386/w32-unwind.h
+index c610c50cbd4..b9a6f336307 100644
+--- a/libgcc/config/i386/w32-unwind.h
++++ b/libgcc/config/i386/w32-unwind.h
+@@ -6,6 +6,7 @@ This file is part of GCC.
+ 
+ GCC is free software; you can redistribute it and/or modify it under
+ the terms of the GNU General Public License as published by the Free
++
+ Software Foundation; either version 3, or (at your option) any later
+ version.
+ 
+diff --git a/libiberty/configure b/libiberty/configure
+index 02fbaabe89e..7fe3ed3df1e 100755
+--- a/libiberty/configure
++++ b/libiberty/configure
+@@ -5336,8 +5336,6 @@ case "${host}" in
+     hppa*64*-*-hpux*)
+ 	# PIC is the default for 64-bit PA HP-UX.
+ 	;;
+-    i[34567]86-*-cygwin* | x86_64-*-cygwin*)
+-	;;
+     i[34567]86-*-mingw* | x86_64-*-mingw*)
+ 	;;
+     i[34567]86-*-interix[3-9]*)
diff --git a/pkgs/development/compilers/gcc/patches/cygwin-remove-relative-w32api-paths.patch b/pkgs/development/compilers/gcc/patches/cygwin-remove-relative-w32api-paths.patch
new file mode 100644
index 000000000000..7f9fd7e60693
--- /dev/null
+++ b/pkgs/development/compilers/gcc/patches/cygwin-remove-relative-w32api-paths.patch
@@ -0,0 +1,12 @@
+diff --git a/gcc/config/i386/cygwin.h b/gcc/config/i386/cygwin.h
+index 93b279d0a92..a266eaabb9c 100644
+--- a/gcc/config/i386/cygwin.h
++++ b/gcc/config/i386/cygwin.h
+@@ -32,7 +32,6 @@ along with GCC; see the file COPYING3.  If not see
+ #define CPP_SPEC "%(cpp_cpu) %{posix:-D_POSIX_SOURCE} \
+   %{pthread:-D_REENTRANT} \
+   %{mwin32:-DWIN32 -D_WIN32 -D__WIN32 -D__WIN32__ %{!ansi:-DWINNT}} \
+-  %{!nostdinc:%{!mno-win32:-idirafter ../include/w32api%s -idirafter ../../include/w32api%s}}\
+ "
+ 
+ #undef STARTFILE_SPEC
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 92369c5d0c60..b0da37f38d01 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -248,4 +248,9 @@ optionals noSysDirs (
     url = "https://inbox.sourceware.org/gcc-patches/20250922182808.2599390-3-corngood@gmail.com/raw";
     hash = "sha256-8I2G4430gkYoWgUued4unqhk8ZCajHf1dcivAeuLZ0E=";
   })
+  ./cygwin-remove-relative-w32api-paths.patch
+]
+
+++ optionals hostPlatform.isCygwin [
+  ./cygwin-allow-pic.patch
 ]
