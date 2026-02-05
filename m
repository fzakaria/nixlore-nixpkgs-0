From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] minimal-bootstrap.gcc46 -> gcc4: update to 4.7.4
Date: Thu, 05 Feb 2026 19:39:58 +0000
Message-ID: <487398.patch.73295443e863@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/73295443e863f55312c4e8d43a6af1d7d821f0a1
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why call it `gcc4` instead of `gcc47`? For the future RISC-V bootstrap,
the best GCC compiler for this stage is a fork of gcc 4.6.4.
---
 .../linux/minimal-bootstrap/default.nix       |  18 +-
 .../linux/minimal-bootstrap/gcc/4.6.cxx.nix   | 157 ---------------
 .../linux/minimal-bootstrap/gcc/4.6.nix       | 156 ---------------
 .../linux/minimal-bootstrap/gcc/4.cxx.nix     | 186 ++++++++++++++++++
 .../linux/minimal-bootstrap/gcc/4.nix         | 173 ++++++++++++++++
 5 files changed, 368 insertions(+), 322 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/4.cxx.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/4.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index a8c44d52fc5c..393a00425aa7 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -136,20 +136,20 @@ lib.makeScope
           bootGawk = gawk-mes;
         };
 
-        gcc46 = callPackage ./gcc/4.6.nix {
+        gcc4 = callPackage ./gcc/4.nix {
           tinycc = tinycc-musl;
           gnumake = gnumake-musl;
           gnutar = gnutar-musl;
         };
 
-        gcc46-cxx = callPackage ./gcc/4.6.cxx.nix {
-          gcc = gcc46;
+        gcc4-cxx = callPackage ./gcc/4.cxx.nix {
+          gcc = gcc4;
           gnumake = gnumake-musl;
-          gnutar = gnutar-musl;
+          gnutar = gnutar-latest;
         };
 
         gcc10 = callPackage ./gcc/10.nix {
-          gcc = gcc46-cxx;
+          gcc = gcc4-cxx;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
         };
@@ -225,7 +225,7 @@ lib.makeScope
 
         # FIXME: better package naming scheme
         gnutar-latest = callPackage ./gnutar/latest.nix {
-          gcc = gcc46;
+          gcc = gcc4;
           gnumake = gnumake-musl;
           gnutarBoot = gnutar-musl;
         };
@@ -286,7 +286,7 @@ lib.makeScope
         };
 
         musl = callPackage ./musl {
-          gcc = gcc46;
+          gcc = gcc4;
           gnumake = gnumake-musl;
         };
 
@@ -381,8 +381,8 @@ lib.makeScope
             echo ${gawk.tests.get-version}
             echo ${gawk-mes.tests.get-version}
             echo ${gawk-static.tests.get-version}
-            echo ${gcc46.tests.get-version}
-            echo ${gcc46-cxx.tests.hello-world}
+            echo ${gcc4.tests.get-version}
+            echo ${gcc4-cxx.tests.hello-world}
             echo ${gcc10.tests.hello-world}
             echo ${gcc-latest.tests.hello-world}
             echo ${gnugrep.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
deleted file mode 100644
index 7404bc4e9c24..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
+++ /dev/null
@@ -1,157 +0,0 @@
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
-  gnupatch,
-  gnused,
-  gnugrep,
-  gawk,
-  diffutils,
-  findutils,
-  gnutar,
-  gzip,
-}:
-let
-  pname = "gcc-cxx";
-  version = "4.6.4";
-
-  src = fetchurl {
-    url = "mirror://gnu/gcc/gcc-${version}/gcc-core-${version}.tar.gz";
-    sha256 = "173kdb188qg79pcz073cj9967rs2vzanyjdjyxy9v0xb0p5sad75";
-  };
-
-  ccSrc = fetchurl {
-    url = "mirror://gnu/gcc/gcc-${version}/gcc-g++-${version}.tar.gz";
-    sha256 = "1fqqk5zkmdg4vmqzdmip9i42q6b82i3f6yc0n86n9021cr7ms2k9";
-  };
-
-  gmpVersion = "4.3.2";
-  gmp = fetchurl {
-    url = "mirror://gnu/gmp/gmp-${gmpVersion}.tar.gz";
-    sha256 = "15rwq54fi3s11izas6g985y9jklm3xprfsmym3v1g6xr84bavqvv";
-  };
-
-  mpfrVersion = "2.4.2";
-  mpfr = fetchurl {
-    url = "mirror://gnu/mpfr/mpfr-${mpfrVersion}.tar.gz";
-    sha256 = "0dxn4904dra50xa22hi047lj8kkpr41d6vb9sd4grca880c7wv94";
-  };
-
-  mpcVersion = "1.0.3";
-  mpc = fetchurl {
-    url = "mirror://gnu/mpc/mpc-${mpcVersion}.tar.gz";
-    sha256 = "1hzci2zrrd7v3g1jk35qindq05hbl0bhjcyyisq9z209xb3fqzb1";
-  };
-
-  patches = [
-    # Remove hardcoded NATIVE_SYSTEM_HEADER_DIR
-    ./no-system-headers.patch
-  ];
-
-  # config.sub was generated with outdated autotools, which get confused by
-  # 4-component target tuples
-  fakeBuildPlatform = lib.strings.removeSuffix "-musl" buildPlatform.config;
-  fakeHostPlatform = lib.strings.removeSuffix "-musl" hostPlatform.config;
-in
-bash.runCommand "${pname}-${version}"
-  {
-    inherit pname version;
-
-    nativeBuildInputs = [
-      gcc
-      binutils
-      gnumake
-      gnupatch
-      gnused
-      gnugrep
-      gawk
-      diffutils
-      findutils
-      gnutar
-      gzip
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
-    tar xzf ${src}
-    tar xzf ${ccSrc}
-    tar xzf ${gmp}
-    tar xzf ${mpfr}
-    tar xzf ${mpc}
-    cd gcc-${version}
-
-    ln -s ../gmp-${gmpVersion} gmp
-    ln -s ../mpfr-${mpfrVersion} mpfr
-    ln -s ../mpc-${mpcVersion} mpc
-
-    # Patch
-    ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
-    # doesn't recognise musl
-    sed -i 's|"os/gnu-linux"|"os/generic"|' libstdc++-v3/configure.host
-
-    # Configure
-    export CC="gcc -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
-    export CFLAGS_FOR_TARGET="-Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
-    export C_INCLUDE_PATH="${musl}/include"
-    export CPLUS_INCLUDE_PATH="$C_INCLUDE_PATH"
-    export LIBRARY_PATH="${musl}/lib"
-
-    bash ./configure \
-      --prefix=$out \
-      --build=${fakeBuildPlatform} \
-      --host=${fakeHostPlatform} \
-      --with-native-system-header-dir=${musl}/include \
-      --with-build-sysroot=${musl} \
-      --enable-languages=c,c++ \
-      --disable-bootstrap \
-      --disable-dependency-tracking \
-      --disable-libmudflap \
-      --disable-libstdcxx-pch \
-      --disable-lto \
-      --disable-multilib
-
-    # Build
-    make -j $NIX_BUILD_CORES
-
-    # Install
-    make -j $NIX_BUILD_CORES install
-  ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix
deleted file mode 100644
index 7814fc9b1bc1..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix
+++ /dev/null
@@ -1,156 +0,0 @@
-{
-  lib,
-  buildPlatform,
-  hostPlatform,
-  fetchurl,
-  bash,
-  tinycc,
-  binutils,
-  gnumake,
-  gnupatch,
-  gnused,
-  gnugrep,
-  gawk,
-  diffutils,
-  findutils,
-  gnutar,
-  gzip,
-}:
-let
-  pname = "gcc";
-  version = "4.6.4";
-
-  src = fetchurl {
-    url = "mirror://gnu/gcc/gcc-${version}/gcc-core-${version}.tar.gz";
-    sha256 = "173kdb188qg79pcz073cj9967rs2vzanyjdjyxy9v0xb0p5sad75";
-  };
-
-  ccSrc = fetchurl {
-    url = "mirror://gnu/gcc/gcc-${version}/gcc-g++-${version}.tar.gz";
-    sha256 = "1fqqk5zkmdg4vmqzdmip9i42q6b82i3f6yc0n86n9021cr7ms2k9";
-  };
-
-  gmpVersion = "4.3.2";
-  gmp = fetchurl {
-    url = "mirror://gnu/gmp/gmp-${gmpVersion}.tar.gz";
-    sha256 = "15rwq54fi3s11izas6g985y9jklm3xprfsmym3v1g6xr84bavqvv";
-  };
-
-  mpfrVersion = "2.4.2";
-  mpfr = fetchurl {
-    url = "mirror://gnu/mpfr/mpfr-${mpfrVersion}.tar.gz";
-    sha256 = "0dxn4904dra50xa22hi047lj8kkpr41d6vb9sd4grca880c7wv94";
-  };
-
-  mpcVersion = "1.0.3";
-  mpc = fetchurl {
-    url = "mirror://gnu/mpc/mpc-${mpcVersion}.tar.gz";
-    sha256 = "1hzci2zrrd7v3g1jk35qindq05hbl0bhjcyyisq9z209xb3fqzb1";
-  };
-
-  patches = [
-    # Remove hardcoded NATIVE_SYSTEM_HEADER_DIR
-    ./no-system-headers.patch
-  ];
-
-  # config.sub was generated with outdated autotools, which get confused by
-  # 4-component target tuples
-  fakeBuildPlatform = lib.strings.removeSuffix "-musl" buildPlatform.config;
-  fakeHostPlatform = lib.strings.removeSuffix "-musl" hostPlatform.config;
-in
-bash.runCommand "${pname}-${version}"
-  {
-    inherit pname version;
-
-    nativeBuildInputs = [
-      tinycc.compiler
-      binutils
-      gnumake
-      gnupatch
-      gnused
-      gnugrep
-      gawk
-      diffutils
-      findutils
-      gnutar
-      gzip
-    ];
-
-    passthru.tests.get-version =
-      result:
-      bash.runCommand "${pname}-get-version-${version}" { } ''
-        ${result}/bin/gcc --version
-        mkdir $out
-      '';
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
-    tar xzf ${src}
-    tar xzf ${ccSrc}
-    tar xzf ${gmp}
-    tar xzf ${mpfr}
-    tar xzf ${mpc}
-    cd gcc-${version}
-
-    ln -s ../gmp-${gmpVersion} gmp
-    ln -s ../mpfr-${mpfrVersion} mpfr
-    ln -s ../mpc-${mpcVersion} mpc
-
-    # Patch
-    ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
-
-    # Configure
-    export CC="tcc -B ${tinycc.libs}/lib"
-    export C_INCLUDE_PATH="${tinycc.libs}/include:$(pwd)/mpfr/src"
-    export CPLUS_INCLUDE_PATH="$C_INCLUDE_PATH"
-
-    # Avoid "Link tests are not allowed after GCC_NO_EXECUTABLES"
-    export lt_cv_shlibpath_overrides_runpath=yes
-    export ac_cv_func_memcpy=yes
-    export ac_cv_func_strerror=yes
-
-    bash ./configure \
-      --prefix=$out \
-      --build=${fakeBuildPlatform} \
-      --host=${fakeHostPlatform} \
-      --with-native-system-header-dir=${tinycc.libs}/include \
-      --with-build-sysroot=${tinycc.libs}/include \
-      --disable-bootstrap \
-      --disable-decimal-float \
-      --disable-dependency-tracking \
-      --disable-libatomic \
-      --disable-libcilkrts \
-      --disable-libgomp \
-      --disable-libitm \
-      --disable-libmudflap \
-      --disable-libquadmath \
-      --disable-libsanitizer \
-      --disable-libssp \
-      --disable-libvtv \
-      --disable-lto \
-      --disable-lto-plugin \
-      --disable-multilib \
-      --disable-plugin \
-      --disable-threads \
-      --enable-languages=c \
-      --enable-static \
-      --disable-shared \
-      --enable-threads=single \
-      --disable-libstdcxx-pch \
-      --disable-build-with-cxx
-
-    # Build
-    make -j $NIX_BUILD_CORES
-
-    # Install
-    make -j $NIX_BUILD_CORES install
-  ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.cxx.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.cxx.nix
new file mode 100644
index 000000000000..87ab4e777ce3
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.cxx.nix
@@ -0,0 +1,186 @@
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
+}:
+let
+  pname = "gcc-cxx";
+
+  altSources = {
+    release = {
+      src = fetchurl {
+        url = "mirror://gnu/gcc/gcc-${version}/gcc-4.7.4.tar.gz";
+        sha256 = "sha256-3bqlg8XU5PCSi/Fdn2tsKDNJ4W7txHveceG4E/bzeBk=";
+      };
+      version = "4.7.4";
+      dir = "gcc-4.7.4";
+    };
+    aarch64Backport = {
+      src = fetchurl {
+        url = "https://github.com/gcc-mirror/gcc/archive/9d2b63d100ae7c99ee8b128fb41086fd85c8f57d.tar.gz";
+        hash = "sha256-i6BRucfi3o892X0Aks/9F8r+wuLi9w8ewXpslJcsj4A=";
+      };
+      version = "4.7.4-unstable-2013-05-07";
+      dir = "gcc-9d2b63d100ae7c99ee8b128fb41086fd85c8f57d";
+    };
+  };
+  altSource =
+    {
+      i686-linux = altSources.release;
+      x86_64-linux = altSources.release;
+      aarch64-linux = altSources.aarch64Backport;
+    }
+    .${buildPlatform.system};
+  src = altSource.src;
+  version = altSource.version;
+  dir = altSource.dir;
+
+  gmpVersion = "4.3.2";
+  gmp = fetchurl {
+    url = "mirror://gnu/gmp/gmp-${gmpVersion}.tar.gz";
+    sha256 = "15rwq54fi3s11izas6g985y9jklm3xprfsmym3v1g6xr84bavqvv";
+  };
+
+  mpfrVersion = "2.4.2";
+  mpfr = fetchurl {
+    url = "mirror://gnu/mpfr/mpfr-${mpfrVersion}.tar.gz";
+    sha256 = "0dxn4904dra50xa22hi047lj8kkpr41d6vb9sd4grca880c7wv94";
+  };
+
+  mpcVersion = "1.0.3";
+  mpc = fetchurl {
+    url = "mirror://gnu/mpc/mpc-${mpcVersion}.tar.gz";
+    sha256 = "1hzci2zrrd7v3g1jk35qindq05hbl0bhjcyyisq9z209xb3fqzb1";
+  };
+
+  # config.sub was generated with outdated autotools, which get confused by
+  # 4-component target tuples
+  fakeBuildPlatform = lib.strings.removeSuffix "-musl" buildPlatform.config;
+  fakeHostPlatform = lib.strings.removeSuffix "-musl" hostPlatform.config;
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
+    tar xzf ${src}
+    tar xzf ${gmp}
+    tar xzf ${mpfr}
+    tar xzf ${mpc}
+    # Unpack even the release tarball for generated source files.
+    tar xzf ${altSources.release.src}
+
+    cd ${dir}/
+
+    ln -s ../gmp-${gmpVersion} gmp
+    ln -s ../mpfr-${mpfrVersion} mpfr
+    ln -s ../mpc-${mpcVersion} mpc
+
+    # Patch
+    #
+    # Generated source file that is excluded from Git tree; copy from release tarball.
+    if test ! -e gcc/gengtype-lex.c; then
+      cp ../${altSources.release.dir}/gcc/gengtype-lex.c gcc/gengtype-lex.c
+    fi
+
+    # doesn't recognise musl
+    sed -i 's|"os/gnu-linux"|"os/generic"|' libstdc++-v3/configure.host
+
+    # Configure
+    export CC="gcc -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
+    export CFLAGS_FOR_TARGET="-Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
+    export C_INCLUDE_PATH="${musl}/include"
+    export CPLUS_INCLUDE_PATH="$C_INCLUDE_PATH"
+    export LIBRARY_PATH="${musl}/lib"
+
+    bash ./configure \
+      --prefix=$out \
+      --build=${fakeBuildPlatform} \
+      --host=${fakeHostPlatform} \
+      --with-native-system-header-dir=${musl}/include \
+      --with-build-sysroot=${musl} \
+      --disable-bootstrap \
+      --disable-decimal-float \
+      --disable-dependency-tracking \
+      --disable-libatomic \
+      --disable-libgomp \
+      --disable-libitm \
+      --disable-libmudflap \
+      --disable-libquadmath \
+      --disable-libssp \
+      --disable-multiarch \
+      --disable-multilib \
+      --disable-nls \
+      --disable-lto \
+      --disable-lto-plugin \
+      --disable-plugin \
+      --disable-threads \
+      --enable-initfini-array \
+      --enable-languages=c,c++
+
+    # Build
+    make -j $NIX_BUILD_CORES
+
+    # Install
+    make -j $NIX_BUILD_CORES install
+  ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.nix
new file mode 100644
index 000000000000..24fc68d7cea2
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.nix
@@ -0,0 +1,173 @@
+{
+  lib,
+  buildPlatform,
+  hostPlatform,
+  fetchurl,
+  bash,
+  tinycc,
+  binutils,
+  gnumake,
+  gnused,
+  gnugrep,
+  gawk,
+  diffutils,
+  findutils,
+  gnutar,
+  gzip,
+}:
+let
+  pname = "gcc";
+
+  altSources = {
+    release = {
+      src = fetchurl {
+        url = "mirror://gnu/gcc/gcc-4.7.4/gcc-4.7.4.tar.gz";
+        sha256 = "sha256-3bqlg8XU5PCSi/Fdn2tsKDNJ4W7txHveceG4E/bzeBk=";
+      };
+      version = "4.7.4";
+      dir = "gcc-4.7.4";
+    };
+    aarch64Backport = {
+      src = fetchurl {
+        url = "https://github.com/gcc-mirror/gcc/archive/9d2b63d100ae7c99ee8b128fb41086fd85c8f57d.tar.gz";
+        hash = "sha256-i6BRucfi3o892X0Aks/9F8r+wuLi9w8ewXpslJcsj4A=";
+      };
+      version = "4.7.4-unstable-2013-05-07";
+      dir = "gcc-9d2b63d100ae7c99ee8b128fb41086fd85c8f57d";
+    };
+  };
+  altSource =
+    {
+      i686-linux = altSources.release;
+      x86_64-linux = altSources.release;
+      aarch64-linux = altSources.aarch64Backport;
+    }
+    .${buildPlatform.system};
+  src = altSource.src;
+  version = altSource.version;
+  dir = altSource.dir;
+
+  gmpVersion = "4.3.2";
+  gmp = fetchurl {
+    url = "mirror://gnu/gmp/gmp-${gmpVersion}.tar.gz";
+    sha256 = "15rwq54fi3s11izas6g985y9jklm3xprfsmym3v1g6xr84bavqvv";
+  };
+
+  mpfrVersion = "2.4.2";
+  mpfr = fetchurl {
+    url = "mirror://gnu/mpfr/mpfr-${mpfrVersion}.tar.gz";
+    sha256 = "0dxn4904dra50xa22hi047lj8kkpr41d6vb9sd4grca880c7wv94";
+  };
+
+  mpcVersion = "1.0.3";
+  mpc = fetchurl {
+    url = "mirror://gnu/mpc/mpc-${mpcVersion}.tar.gz";
+    sha256 = "1hzci2zrrd7v3g1jk35qindq05hbl0bhjcyyisq9z209xb3fqzb1";
+  };
+
+  # config.sub was generated with outdated autotools, which get confused by
+  # 4-component target tuples
+  fakeBuildPlatform = lib.strings.removeSuffix "-musl" buildPlatform.config;
+  fakeHostPlatform = lib.strings.removeSuffix "-musl" hostPlatform.config;
+in
+bash.runCommand "${pname}-${version}"
+  {
+    inherit pname version;
+
+    nativeBuildInputs = [
+      tinycc.compiler
+      binutils
+      gnumake
+      gnused
+      gnugrep
+      gawk
+      diffutils
+      findutils
+      gnutar
+      gzip
+    ];
+
+    passthru.tests.get-version =
+      result:
+      bash.runCommand "${pname}-get-version-${version}" { } ''
+        ${result}/bin/gcc --version
+        mkdir $out
+      '';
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
+    tar xzf ${src}
+    tar xzf ${gmp}
+    tar xzf ${mpfr}
+    tar xzf ${mpc}
+    # Unpack even the release tarball for generated source files.
+    tar xzf ${altSources.release.src}
+
+    cd ${dir}/
+
+    ln -s ../gmp-${gmpVersion} gmp
+    ln -s ../mpfr-${mpfrVersion} mpfr
+    ln -s ../mpc-${mpcVersion} mpc
+
+    # Patch
+    #
+    # Generated source file that is excluded from Git tree; copy from release tarball.
+    if test ! -e gcc/gengtype-lex.c; then
+      cp ../${altSources.release.dir}/gcc/gengtype-lex.c gcc/gengtype-lex.c
+    fi
+
+    # Configure
+    export CC="tcc -B ${tinycc.libs}/lib"
+    export C_INCLUDE_PATH="${tinycc.libs}/include:$(pwd)/mpfr/src"
+    export CPLUS_INCLUDE_PATH="$C_INCLUDE_PATH"
+
+    # Avoid "Link tests are not allowed after GCC_NO_EXECUTABLES"
+    export lt_cv_shlibpath_overrides_runpath=yes
+    export ac_cv_func_memcpy=yes
+    export ac_cv_func_strerror=yes
+
+    bash ./configure \
+      --prefix=$out \
+      --build=${fakeBuildPlatform} \
+      --host=${fakeHostPlatform} \
+      --with-native-system-header-dir=${tinycc.libs}/include \
+      --with-build-sysroot=${tinycc.libs}/include \
+      --disable-bootstrap \
+      --disable-decimal-float \
+      --disable-dependency-tracking \
+      --disable-libatomic \
+      --disable-libcilkrts \
+      --disable-libgomp \
+      --disable-libitm \
+      --disable-libmudflap \
+      --disable-libquadmath \
+      --disable-libsanitizer \
+      --disable-libssp \
+      --disable-libvtv \
+      --disable-lto \
+      --disable-lto-plugin \
+      --disable-multilib \
+      --disable-plugin \
+      --disable-threads \
+      --enable-languages=c \
+      --enable-static \
+      --disable-shared \
+      --enable-threads=single \
+      --disable-libstdcxx-pch \
+      --disable-build-with-cxx
+
+    # Build
+    make -j $NIX_BUILD_CORES
+
+    # Install
+    make -j $NIX_BUILD_CORES install
+  ''
