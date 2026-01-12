From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] minimal-bootstrap: speed up ./configure
Date: Mon, 12 Jan 2026 14:27:59 +0000
Message-ID: <479367.patch.24dd69e23373@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/24dd69e23373eecab2535db56540bdda8311f723
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, stdenv runs configure using --disable-dependency-tracking.
This commit adds the same flag to most manual invocations of autotools
configure scripts in minimal-bootstrap.

However, the flag does not apply to musl & zlib, which come with
handwritten configure scripts. It also does not apply to Python, where
the dependency tracking feature is already disabled in automake config.
---
 pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix      | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix       | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix  | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix   | 2 ++
 pkgs/os-specific/linux/minimal-bootstrap/bison/default.nix     | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix    | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix  | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/diffutils/default.nix | 3 ++-
 pkgs/os-specific/linux/minimal-bootstrap/diffutils/static.nix  | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/findutils/default.nix | 3 ++-
 pkgs/os-specific/linux/minimal-bootstrap/findutils/static.nix  | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gawk/default.nix      | 3 ++-
 pkgs/os-specific/linux/minimal-bootstrap/gawk/mes.nix          | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix       | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix            | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix       | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix           | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix        | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix     | 3 ++-
 pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix    | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix     | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gnumake/musl.nix      | 3 ++-
 pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix    | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix   | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix     | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gnutar/latest.nix     | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gnutar/mes.nix        | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix       | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gnutar/static.nix     | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/gzip/default.nix      | 3 ++-
 pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix       | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix   | 1 +
 pkgs/os-specific/linux/minimal-bootstrap/xz/default.nix        | 3 ++-
 33 files changed, 41 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index 61e2dcd3352f..c4d4d0284824 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -109,6 +109,7 @@ bootBash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       --without-bash-malloc
 
     # Build
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix
index 5f6d6abdab61..38ad81155493 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix
@@ -62,6 +62,7 @@ bash.runCommand "${pname}-${version}"
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
       --without-bash-malloc \
+      --disable-dependency-tracking \
       --enable-static-link \
       CC=musl-gcc
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
index 03f3afa4ad72..3b2a772797bf 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
@@ -42,6 +42,7 @@ let
     "--build=${buildPlatform.config}"
     "--host=${hostPlatform.config}"
     "--with-sysroot=/"
+    "--disable-dependency-tracking"
     "--enable-deterministic-archives"
     # depends on bison
     "--disable-gprofng"
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
index 62716ac9a1b8..203a12aabb2c 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -39,6 +39,8 @@ let
     "--build=${buildPlatform.config}"
     "--host=${hostPlatform.config}"
 
+    "--disable-dependency-tracking"
+
     "--with-sysroot=/"
     "--enable-deterministic-archives"
     # depends on bison
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bison/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bison/default.nix
index c13629ad99c7..a2ea6fb5cf81 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bison/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bison/default.nix
@@ -70,6 +70,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       CC=musl-gcc
 
     # Build
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
index d48c843cfef7..b838f63041cd 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
@@ -26,6 +26,7 @@ let
     "--prefix=${placeholder "out"}"
     "--build=${buildPlatform.config}"
     "--host=${hostPlatform.config}"
+    "--disable-dependency-tracking"
     # musl 1.1.x doesn't use 64bit time_t
     "--disable-year2038"
     # libstdbuf.so fails in static builds
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix
index 304199e283c4..a9884b3fb5e8 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix
@@ -31,6 +31,7 @@ let
     "--prefix=${placeholder "out"}"
     "--build=${buildPlatform.config}"
     "--host=${hostPlatform.config}"
+    "--disable-dependency-tracking"
     # libstdbuf.so fails in static builds
     "--enable-no-install-program=stdbuf"
     "--enable-single-binary=symlinks"
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/diffutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/diffutils/default.nix
index cfe9e81fbcf2..24df2eca1469 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/diffutils/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/diffutils/default.nix
@@ -65,7 +65,8 @@ bash.runCommand "${pname}-${version}"
     bash ./configure \
       --prefix=$out \
       --build=${buildPlatform.config} \
-      --host=${hostPlatform.config}
+      --host=${hostPlatform.config} \
+      --disable-dependency-tracking
 
     # Build
     make -j $NIX_BUILD_CORES AR="tcc -ar"
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/diffutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/diffutils/static.nix
index 632c02a687d7..625819146a74 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/diffutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/diffutils/static.nix
@@ -68,6 +68,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       CC=musl-gcc \
       CFLAGS=-static \
       ac_cv_path_PR_PROGRAM=pr
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/findutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/findutils/default.nix
index a6540fd678fd..d04485f0a7d0 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/findutils/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/findutils/default.nix
@@ -70,7 +70,8 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
-      --disable-year2038
+      --disable-year2038 \
+      --disable-dependency-tracking
 
     # Build
     make -j $NIX_BUILD_CORES
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/findutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/findutils/static.nix
index b96a9de34d95..39410bb928b8 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/findutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/findutils/static.nix
@@ -69,6 +69,7 @@ bash.runCommand "${pname}-${version}"
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
       --disable-year2038 \
+      --disable-dependency-tracking \
       CC=musl-gcc \
       CFLAGS=-static
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gawk/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gawk/default.nix
index 4e1e0ef654ec..551c2029bee0 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gawk/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gawk/default.nix
@@ -55,7 +55,8 @@ bash.runCommand "${pname}-${version}"
     bash ./configure \
       --prefix=$out \
       --build=${buildPlatform.config} \
-      --host=${hostPlatform.config}
+      --host=${hostPlatform.config} \
+      --disable-dependency-tracking
 
     # Build
     make -j $NIX_BUILD_CORES
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gawk/mes.nix b/pkgs/os-specific/linux/minimal-bootstrap/gawk/mes.nix
index ed9b88213a10..cbe4da046058 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gawk/mes.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gawk/mes.nix
@@ -62,6 +62,7 @@ bash.runCommand "${pname}-${version}"
     bash ./configure \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       --disable-nls \
       --prefix=$out
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix
index e468b9c3e704..e6b20ad4d5e6 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix
@@ -61,6 +61,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       CC=musl-gcc \
       CFLAGS=-static
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
index df227ca7d363..2823fdc10050 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
@@ -140,6 +140,7 @@ bash.runCommand "${pname}-${version}"
       --with-sysroot=${musl} \
       --enable-languages=c,c++ \
       --disable-bootstrap \
+      --disable-dependency-tracking \
       --disable-libmpx \
       --disable-libsanitizer \
       --disable-lto \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
index cb778f0ddc40..bf2b915aac2e 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
@@ -138,6 +138,7 @@ bash.runCommand "${pname}-${version}"
       --with-build-sysroot=${musl} \
       --enable-languages=c,c++ \
       --disable-bootstrap \
+      --disable-dependency-tracking \
       --disable-libmudflap \
       --disable-libstdcxx-pch \
       --disable-lto \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix
index 2335cf80057e..ae29539e82be 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix
@@ -121,6 +121,7 @@ bash.runCommand "${pname}-${version}"
       --with-build-sysroot=${tinycc.libs}/include \
       --disable-bootstrap \
       --disable-decimal-float \
+      --disable-dependency-tracking \
       --disable-libatomic \
       --disable-libcilkrts \
       --disable-libgomp \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
index d217354f44be..3eb77a635a20 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
@@ -135,6 +135,7 @@ bash.runCommand "${pname}-${version}"
       --with-sysroot=${musl} \
       --enable-languages=c,c++ \
       --disable-bootstrap \
+      --disable-dependency-tracking \
       --disable-libsanitizer \
       --disable-lto \
       --disable-multilib \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
index d85ef5f65f65..65e9dfc4e245 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
@@ -101,7 +101,8 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
-      --with-headers=${linux-headers}/include
+      --with-headers=${linux-headers}/include \
+      --disable-dependency-tracking
 
     # Build
     make -j $NIX_BUILD_CORES
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix
index cf6b9d9e246e..cfdd01efed61 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix
@@ -69,6 +69,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       CC=musl-gcc \
       CFLAGS=-static
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix
index b999ce6369bf..2445452ecf03 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix
@@ -69,6 +69,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       CC=musl-gcc
 
     # Build
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/musl.nix
index 1af7ce5b0fd6..073e5a29f6f0 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/musl.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/musl.nix
@@ -68,7 +68,8 @@ bash.runCommand "${pname}-${version}"
     bash ./configure \
       --prefix=$out \
       --build=${buildPlatform.config} \
-      --host=${hostPlatform.config}
+      --host=${hostPlatform.config} \
+      --disable-dependency-tracking
 
     # Build
     make AR="tcc -ar"
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix
index 71ba606e2b45..a1f762aa2e24 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix
@@ -78,6 +78,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       CC=musl-gcc \
       CFLAGS="-static -std=gnu17"
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix
index 7dcd3798c26a..7326f3189b05 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix
@@ -69,6 +69,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       CC=musl-gcc \
       CFLAGS=-static
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix
index ef6d510ce804..d8d84c355590 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix
@@ -61,6 +61,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       CC=musl-gcc \
       CFLAGS=-static
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/latest.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/latest.nix
index c52636ca0273..a6fa0619dd0b 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/latest.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/latest.nix
@@ -57,6 +57,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       CC=musl-gcc
 
     # Build
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/mes.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/mes.nix
index 4cad3b1abf14..1200904a87ac 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/mes.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/mes.nix
@@ -50,6 +50,7 @@ bash.runCommand "${pname}-${version}"
     bash ./configure \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       --disable-nls \
       --prefix=$out
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix
index 08d77ab5d1ae..d450cf1ef92a 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix
@@ -56,6 +56,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       --disable-nls
 
     # Build
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/static.nix
index ec325ad8895d..7e2655e8032a 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/static.nix
@@ -61,6 +61,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       CC=musl-gcc \
       CFLAGS=-static
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gzip/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gzip/default.nix
index 7b0d5cfba17c..ccadfb2796c8 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gzip/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gzip/default.nix
@@ -51,7 +51,8 @@ bash.runCommand "${pname}-${version}"
 
     # Configure
     export CC="tcc -B ${tinycc.libs}/lib -Dstrlwr=unused"
-    bash ./configure --prefix=$out
+    bash ./configure --prefix=$out \
+      --disable-dependency-tracking
 
     # Build
     make
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
index f6e16414b417..82e161329f40 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
@@ -68,6 +68,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       CC=musl-gcc \
       CFLAGS=-static
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix
index bbc7ea0c6319..7bf32df8ecb9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix
@@ -68,6 +68,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
       CC=musl-gcc \
       CXXFLAGS=-static
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/xz/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/xz/default.nix
index ade7c80ecb74..f9ea575ebf0c 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/xz/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/xz/default.nix
@@ -74,7 +74,8 @@ bash.runCommand "${pname}-${version}"
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
       --disable-shared \
-      --disable-assembler
+      --disable-assembler \
+      --disable-dependency-tracking
 
     # Build
     make -j $NIX_BUILD_CORES
