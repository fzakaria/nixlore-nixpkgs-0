From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] minimal-bootstrap: gcc8 -> gcc10
Date: Mon, 12 Jan 2026 14:27:57 +0000
Message-ID: <479367.patch.e85991050ab2@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/e85991050ab22ea3d6c68c23a0547fb07bc9e19a
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |   6 +-
 .../linux/minimal-bootstrap/gcc/10.nix        | 154 ++++++++++++++++++
 .../linux/minimal-bootstrap/gcc/8.nix         | 152 -----------------
 3 files changed, 157 insertions(+), 155 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/8.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 6a71384c6a0c..d194ed00ee64 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -150,7 +150,7 @@ lib.makeScope
         gawk = gawk-mes;
       };
 
-      gcc8 = callPackage ./gcc/8.nix {
+      gcc10 = callPackage ./gcc/10.nix {
         gcc = gcc46-cxx;
         gnumake = gnumake-musl;
         gnutar = gnutar-latest;
@@ -159,7 +159,7 @@ lib.makeScope
       };
 
       gcc-latest = callPackage ./gcc/latest.nix {
-        gcc = gcc8;
+        gcc = gcc10;
         gnumake = gnumake-musl;
         gnutar = gnutar-latest;
         # FIXME: not sure why new gawk doesn't work
@@ -391,7 +391,7 @@ lib.makeScope
         echo ${gawk-static.tests.get-version}
         echo ${gcc46.tests.get-version}
         echo ${gcc46-cxx.tests.hello-world}
-        echo ${gcc8.tests.hello-world}
+        echo ${gcc10.tests.hello-world}
         echo ${gcc-latest.tests.hello-world}
         echo ${gcc-glibc.tests.hello-world}
         echo ${glibc.tests.hello-world}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
new file mode 100644
index 000000000000..df227ca7d363
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
@@ -0,0 +1,154 @@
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
+  # Cannot use 10.5.0, see:
+  # https://gcc.gnu.org/bugzilla/show_bug.cgi?format=multiple&id=110716
+  version = "10.4.0";
+
+  src = fetchurl {
+    url = "mirror://gnu/gcc/gcc-${version}/gcc-${version}.tar.xz";
+    hash = "sha256-ySl9W818tD89/C/tU4npSMkxL9li72pM5FXP+WPr5PE=";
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
+    tar xf ${isl}
+    cd gcc-${version}
+
+    ln -s ../gmp-${gmpVersion} gmp
+    ln -s ../mpfr-${mpfrVersion} mpfr
+    ln -s ../mpc-${mpcVersion} mpc
+    ln -s ../isl-${islVersion} isl
+
+    # Patch
+    # doesn't recognise musl
+    sed -i 's|"os/gnu-linux"|"os/generic"|' libstdc++-v3/configure.host
+
+    # Configure
+    export CC="gcc -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
+    export CXX="g++ -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
+    export CFLAGS_FOR_TARGET="-Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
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
+      --disable-bootstrap \
+      --disable-libmpx \
+      --disable-libsanitizer \
+      --disable-lto \
+      --disable-multilib \
+      --disable-plugin
+
+    # Build
+    make -j $NIX_BUILD_CORES
+
+    # Install
+    make -j $NIX_BUILD_CORES install-strip
+  ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/8.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/8.nix
deleted file mode 100644
index 683aaeb24315..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/8.nix
+++ /dev/null
@@ -1,152 +0,0 @@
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
-  version = "8.5.0";
-
-  src = fetchurl {
-    url = "mirror://gnu/gcc/gcc-${version}/gcc-${version}.tar.xz";
-    hash = "sha256-0wiEGlEbuDCmEAOXsAQtskzhH2Qtq26m7kSELlMl7VA=";
-  };
-
-  # last version to compile with gcc 4.6
-  gmpVersion = "6.2.1";
-  gmp = fetchurl {
-    url = "mirror://gnu/gmp/gmp-${gmpVersion}.tar.xz";
-    hash = "sha256-/UgpkSzd0S+EGBw0Ucx1K+IkZD6H+sSXtp7d2txJtPI=";
-  };
-
-  mpfrVersion = "4.2.1";
-  mpfr = fetchurl {
-    url = "mirror://gnu/mpfr/mpfr-${mpfrVersion}.tar.xz";
-    hash = "sha256-J3gHNTpnJpeJlpRa8T5Sgp46vXqaW3+yeTiU4Y8fy7I=";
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
-    tar xf ${isl}
-    cd gcc-${version}
-
-    ln -s ../gmp-${gmpVersion} gmp
-    ln -s ../mpfr-${mpfrVersion} mpfr
-    ln -s ../mpc-${mpcVersion} mpc
-    ln -s ../isl-${islVersion} isl
-
-    # Patch
-    # doesn't recognise musl
-    sed -i 's|"os/gnu-linux"|"os/generic"|' libstdc++-v3/configure.host
-
-    # Configure
-    export CC="gcc -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
-    export CXX="g++ -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
-    export CFLAGS_FOR_TARGET="-Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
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
-      --disable-bootstrap \
-      --disable-libmpx \
-      --disable-libsanitizer \
-      --disable-lto \
-      --disable-multilib \
-      --disable-plugin
-
-    # Build
-    make -j $NIX_BUILD_CORES
-
-    # Install
-    make -j $NIX_BUILD_CORES install-strip
-  ''
