From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] minimal-bootstrap.gcc-glibc: split for gcc-ng, use wrapper
Date: Wed, 25 Feb 2026 18:18:55 +0000
Message-ID: <494106.patch.67964688209b@nixpkgs.nixlore.dev>
In-Reply-To: <494106@nixpkgs.nixlore.dev>
References: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106/commits/67964688209b3eb081d350d310a3e86bf47dea23
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  20 ++-
 .../linux/minimal-bootstrap/gcc/glibc.nix     | 163 ------------------
 2 files changed, 19 insertions(+), 164 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 95a94ca4ba0b..c377cf4d9273 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -532,10 +532,28 @@ lib.makeScope
         test = tests.full;
       }
       // (lib.optionalAttrs (hostPlatform.libc == "glibc")) {
-        gcc-glibc = callPackage ./gcc/glibc.nix {
+        gcc-glibc-unwrapped = callPackage ./gcc/ng.nix {
+          binutils-buildbuild = binutils;
+          binutils-buildtarget = binutils;
+          binutils-hosttarget = binutils-static;
           gcc = gcc-latest;
+          gcc-buildbuild = gcc-latest;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
+          libc = glibc;
+          libc-headers = glibc;
+          targetPlatform = hostPlatform;
+        };
+
+        gcc-glibc = callPackage ./gcc/wrapper.nix {
+          bash-build = bash;
+          bash = bash-static;
+          binutils = binutils-static;
+          gcc-unwrapped = gcc-glibc-unwrapped;
+          libc = glibc;
+          targetPlatform = hostPlatform;
+          dynamicLinkerGlob = "${glibc}/lib/ld-linux*.so.2";
+          staticLibgcc = true;
         };
 
         glibc = callPackage ./glibc {
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
deleted file mode 100644
index 9608b8d988e5..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-{
-  lib,
-  buildPlatform,
-  hostPlatform,
-  fetchurl,
-  bash,
-  coreutils,
-  gcc,
-  glibc,
-  musl,
-  binutils,
-  gnumake,
-  gnused,
-  gnugrep,
-  gawk,
-  diffutils,
-  findutils,
-  gnutar,
-  gzip,
-  bzip2,
-  xz,
-}:
-let
-  pname = "gcc";
-  version = "16.2.0";
-  linkerName =
-    {
-      i686-linux = "ld-linux.so.2";
-      x86_64-linux = "ld-linux-x86-64.so.2";
-    }
-    .${hostPlatform.system};
-
-  src = fetchurl {
-    url = "mirror://gnu/gcc/gcc-${version}/gcc-${version}.tar.xz";
-    hash = "sha256-5nOOKVl/czJwcxqpBgDzf/3ARQed/CfsfoGSzIEIXD4=";
-  };
-
-  gmpVersion = "6.3.0";
-  gmp = fetchurl {
-    url = "mirror://gnu/gmp/gmp-${gmpVersion}.tar.xz";
-    hash = "sha256-o8K4AgG4nmhhb0rTC8Zq7kknw85Q4zkpyoGdXENTiJg=";
-  };
-
-  mpfrVersion = "4.2.2";
-  mpfr = fetchurl {
-    url = "mirror://gnu/mpfr/mpfr-${mpfrVersion}.tar.xz";
-    hash = "sha256-tnugOD736KhWNzTi6InvXsPDuJigHQD6CmhprYHGzgE=";
-  };
-
-  mpcVersion = "1.4.1";
-  mpc = fetchurl {
-    url = "mirror://gnu/mpc/mpc-${mpcVersion}.tar.xz";
-    hash = "sha256-kSBM0y8WS9O3yZLUpqjOZRlRGq2rMPeLaYLQv41z6TE=";
-  };
-in
-bash.runCommand "${pname}-${version}"
-  {
-    inherit pname version;
-
-    nativeBuildInputs = [
-      gcc
-      binutils
-      gnumake
-      gnused
-      gnugrep
-      gawk
-      diffutils
-      findutils
-      gnutar
-      gzip
-      bzip2
-      xz
-    ];
-
-    passthru.tests.hello-world =
-      result:
-      bash.runCommand "${pname}-simple-program-${version}"
-        {
-          nativeBuildInputs = [
-            binutils
-            result
-          ];
-        }
-        ''
-          cat <<EOF >> test.c
-          #include <stdio.h>
-          int main() {
-            printf("Hello World!\n");
-            return 0;
-          }
-          EOF
-          gcc -o test test.c
-          ./test
-          mkdir $out
-        '';
-
-    meta = {
-      description = "GNU Compiler Collection, version ${version}";
-      homepage = "https://gcc.gnu.org";
-      license = lib.licenses.gpl3Plus;
-      teams = [ lib.teams.minimal-bootstrap ];
-      platforms = lib.platforms.unix;
-      mainProgram = "gcc";
-    };
-  }
-  ''
-    # Unpack
-    tar xf ${src}
-    tar xf ${gmp}
-    tar xf ${mpfr}
-    tar xf ${mpc}
-    cd gcc-${version}
-
-    ln -s ../gmp-${gmpVersion} gmp
-    ln -s ../mpfr-${mpfrVersion} mpfr
-    ln -s ../mpc-${mpcVersion} mpc
-
-    # Configure
-    export CC="gcc -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
-    export CXX="g++ -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
-    export CFLAGS="-O1 -pipe"
-    export CXXFLAGS="-O1 -pipe"
-    export CFLAGS_FOR_TARGET="-O0"
-    export CXXFLAGS_FOR_TARGET="-O0"
-
-    bash ./configure \
-      --prefix=$out \
-      --build=${buildPlatform.config} \
-      --host=${hostPlatform.config} \
-      --with-native-system-header-dir=${glibc}/include \
-      --enable-languages=c,c++ \
-      --enable-checking=release \
-      --disable-bootstrap \
-      --disable-dependency-tracking \
-      --disable-libsanitizer \
-      --disable-libssp \
-      --disable-libgomp \
-      --disable-libquadmath \
-      --disable-libitm \
-      --disable-libvtv \
-      --disable-libatomic \
-      --disable-libstdcxx-pch \
-      --disable-lto \
-      --disable-multilib \
-      --disable-nls \
-      --disable-plugin \
-      --with-specs="%x{-dynamic-linker=${glibc}/lib/${linkerName}} %x{-L${glibc}/lib/} -B${glibc}/lib" \
-      --without-isl \
-      --disable-libstdcxx-backtrace \
-      --disable-libstdcxx-filesystem-ts
-
-    # Build
-    make -j $NIX_BUILD_CORES
-
-    # Install
-    make -j $NIX_BUILD_CORES install-strip
-
-    # Header installation tools retain build-time bash and sed unnecessarily.
-    rm -rf $out/libexec/gcc/*/*/install-tools $out/lib/gcc/*/*/install-tools
-
-    # libstdc++ gdb pretty-printers + man pages are unused downstream.
-    rm -rf $out/share/gcc-*/python $out/share/man $out/share/info
-  ''
