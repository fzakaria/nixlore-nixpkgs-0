From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minimal-bootstrap: swap intermediate GCC to 7.5
Date: Wed, 06 May 2026 16:50:43 +0000
Message-ID: <517369.patch.0a2548ebba3a@nixpkgs.nixlore.dev>
In-Reply-To: <517369@nixpkgs.nixlore.dev>
References: <517369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517369/commits/0a2548ebba3a8b3a75a55fc9b91d7dfba532502a
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |   2 +-
 .../linux/minimal-bootstrap/gcc/10.nix        | 168 ------------------
 .../linux/minimal-bootstrap/gcc/7.5.nix       | 168 ++++++++++++++++++
 3 files changed, 169 insertions(+), 169 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/7.5.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index a8c44d52fc5c..2fcb9ad21f75 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -148,7 +148,7 @@ lib.makeScope
           gnutar = gnutar-musl;
         };
 
-        gcc10 = callPackage ./gcc/10.nix {
+        gcc10 = callPackage ./gcc/7.5.nix {
           gcc = gcc46-cxx;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
deleted file mode 100644
index 32d31f1f098f..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
+++ /dev/null
@@ -1,168 +0,0 @@
-{
-  lib,
-  buildPlatform,
-  hostPlatform,
-  fetchurl,
-  bash,
-  coreutils,
-  gcc,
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
-  # Cannot use 10.5.0, see:
-  # https://gcc.gnu.org/bugzilla/show_bug.cgi?format=multiple&id=110716
-  version = "10.4.0";
-
-  src = fetchurl {
-    url = "mirror://gnu/gcc/gcc-${version}/gcc-${version}.tar.xz";
-    hash = "sha256-ySl9W818tD89/C/tU4npSMkxL9li72pM5FXP+WPr5PE=";
-  };
-
-  # last version to compile with gcc 4.6
-  gmpVersion = "6.2.1";
-  gmp = fetchurl {
-    url = "mirror://gnu/gmp/gmp-${gmpVersion}.tar.xz";
-    hash = "sha256-/UgpkSzd0S+EGBw0Ucx1K+IkZD6H+sSXtp7d2txJtPI=";
-  };
-
-  mpfrVersion = "4.2.2";
-  mpfr = fetchurl {
-    url = "mirror://gnu/mpfr/mpfr-${mpfrVersion}.tar.xz";
-    hash = "sha256-tnugOD736KhWNzTi6InvXsPDuJigHQD6CmhprYHGzgE=";
-  };
-
-  mpcVersion = "1.3.1";
-  mpc = fetchurl {
-    url = "mirror://gnu/mpc/mpc-${mpcVersion}.tar.gz";
-    hash = "sha256-q2QkkvXPiCt0qgy3MM1BCoHtzb7IlRg86TDnBsHHWbg=";
-  };
-
-  islVersion = "0.24";
-  isl = fetchurl {
-    url = "https://gcc.gnu.org/pub/gcc/infrastructure/isl-${islVersion}.tar.bz2";
-    hash = "sha256-/PeN2WVsEOuM+fvV9ZoLawE4YgX+GTSzsoegoYmBRcA=";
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
-            musl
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
-          musl-gcc -o test test.c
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
-    # Patch
-    # doesn't recognise musl
-    sed -i 's|"os/gnu-linux"|"os/generic"|' libstdc++-v3/configure.host
-
-    # Configure
-    export CC="gcc -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
-    export CXX="g++ -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
-    export CFLAGS="-O1"
-    export CXXFLAGS="-O1"
-    export CFLAGS_FOR_TARGET="-O0 -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
-    export CXXFLAGS_FOR_TARGET="$CFLAGS_FOR_TARGET"
-    export C_INCLUDE_PATH="${musl}/include"
-    export CPLUS_INCLUDE_PATH="$C_INCLUDE_PATH"
-    export LIBRARY_PATH="${musl}/lib"
-
-    bash ./configure \
-      --prefix=$out \
-      --build=${buildPlatform.config} \
-      --host=${hostPlatform.config} \
-      --with-native-system-header-dir=/include \
-      --with-sysroot=${musl} \
-      --enable-languages=c,c++ \
-      --enable-checking=release \
-      --disable-bootstrap \
-      --disable-dependency-tracking \
-      --disable-libmpx \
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
-      --without-isl \
-      --disable-libstdcxx-filesystem-ts \
-      --disable-shared
-
-    # Build
-    make -j $NIX_BUILD_CORES
-
-    # Install
-    make -j $NIX_BUILD_CORES install-strip
-  ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/7.5.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/7.5.nix
new file mode 100644
index 000000000000..01791017c148
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/7.5.nix
@@ -0,0 +1,168 @@
+{
+  lib,
+  buildPlatform,
+  hostPlatform,
+  fetchurl,
+  bash,
+  coreutils,
+  gcc,
+  musl,
+  binutils,
+  gnumake,
+  gnused,
+  gnugrep,
+  gawk,
+  diffutils,
+  findutils,
+  gnutar,
+  gzip,
+  bzip2,
+  xz,
+}:
+let
+  pname = "gcc";
+  # GCC 7.5: smallest C++98-host-buildable GCC that emits C++14, so it can
+  # still host the final gcc-latest / gcc-glibc build.
+  version = "7.5.0";
+
+  src = fetchurl {
+    url = "mirror://gnu/gcc/gcc-${version}/gcc-${version}.tar.xz";
+    hash = "sha256-uBlG5/AfkFKKH3NSqwjMYCuczAXU5E2kvVAcWhie5mE=";
+  };
+
+  # last version to compile with gcc 4.6
+  gmpVersion = "6.2.1";
+  gmp = fetchurl {
+    url = "mirror://gnu/gmp/gmp-${gmpVersion}.tar.xz";
+    hash = "sha256-/UgpkSzd0S+EGBw0Ucx1K+IkZD6H+sSXtp7d2txJtPI=";
+  };
+
+  mpfrVersion = "4.2.2";
+  mpfr = fetchurl {
+    url = "mirror://gnu/mpfr/mpfr-${mpfrVersion}.tar.xz";
+    hash = "sha256-tnugOD736KhWNzTi6InvXsPDuJigHQD6CmhprYHGzgE=";
+  };
+
+  mpcVersion = "1.3.1";
+  mpc = fetchurl {
+    url = "mirror://gnu/mpc/mpc-${mpcVersion}.tar.gz";
+    hash = "sha256-q2QkkvXPiCt0qgy3MM1BCoHtzb7IlRg86TDnBsHHWbg=";
+  };
+
+  islVersion = "0.24";
+  isl = fetchurl {
+    url = "https://gcc.gnu.org/pub/gcc/infrastructure/isl-${islVersion}.tar.bz2";
+    hash = "sha256-/PeN2WVsEOuM+fvV9ZoLawE4YgX+GTSzsoegoYmBRcA=";
+  };
+in
+bash.runCommand "${pname}-${version}"
+  {
+    inherit pname version;
+
+    nativeBuildInputs = [
+      gcc
+      binutils
+      gnumake
+      gnused
+      gnugrep
+      gawk
+      diffutils
+      findutils
+      gnutar
+      gzip
+      bzip2
+      xz
+    ];
+
+    passthru.tests.hello-world =
+      result:
+      bash.runCommand "${pname}-simple-program-${version}"
+        {
+          nativeBuildInputs = [
+            binutils
+            musl
+            result
+          ];
+        }
+        ''
+          cat <<EOF >> test.c
+          #include <stdio.h>
+          int main() {
+            printf("Hello World!\n");
+            return 0;
+          }
+          EOF
+          musl-gcc -o test test.c
+          ./test
+          mkdir $out
+        '';
+
+    meta = {
+      description = "GNU Compiler Collection, version ${version}";
+      homepage = "https://gcc.gnu.org";
+      license = lib.licenses.gpl3Plus;
+      teams = [ lib.teams.minimal-bootstrap ];
+      platforms = lib.platforms.unix;
+      mainProgram = "gcc";
+    };
+  }
+  ''
+    # Unpack
+    tar xf ${src}
+    tar xf ${gmp}
+    tar xf ${mpfr}
+    tar xf ${mpc}
+    cd gcc-${version}
+
+    ln -s ../gmp-${gmpVersion} gmp
+    ln -s ../mpfr-${mpfrVersion} mpfr
+    ln -s ../mpc-${mpcVersion} mpc
+
+    # Patch
+    # doesn't recognise musl
+    sed -i 's|"os/gnu-linux"|"os/generic"|' libstdc++-v3/configure.host
+
+    # Configure
+    export CC="gcc -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
+    export CXX="g++ -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
+    export CFLAGS="-O1"
+    export CXXFLAGS="-O1"
+    export CFLAGS_FOR_TARGET="-O0 -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
+    export CXXFLAGS_FOR_TARGET="$CFLAGS_FOR_TARGET"
+    export C_INCLUDE_PATH="${musl}/include"
+    export CPLUS_INCLUDE_PATH="$C_INCLUDE_PATH"
+    export LIBRARY_PATH="${musl}/lib"
+
+    bash ./configure \
+      --prefix=$out \
+      --build=${buildPlatform.config} \
+      --host=${hostPlatform.config} \
+      --with-native-system-header-dir=/include \
+      --with-sysroot=${musl} \
+      --enable-languages=c,c++ \
+      --enable-checking=release \
+      --disable-bootstrap \
+      --disable-dependency-tracking \
+      --disable-libmpx \
+      --disable-libsanitizer \
+      --disable-libssp \
+      --disable-libgomp \
+      --disable-libquadmath \
+      --disable-libitm \
+      --disable-libvtv \
+      --disable-libatomic \
+      --disable-libstdcxx-pch \
+      --disable-lto \
+      --disable-multilib \
+      --disable-nls \
+      --disable-plugin \
+      --without-isl \
+      --disable-libstdcxx-filesystem-ts \
+      --disable-shared
+
+    # Build
+    make -j $NIX_BUILD_CORES
+
+    # Install
+    make -j $NIX_BUILD_CORES install-strip
+  ''
