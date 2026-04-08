From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minimal-bootstrap: Use minimal gcc wrapper
Date: Wed, 08 Apr 2026 09:25:49 +0000
Message-ID: <507836.patch.0150e1894f23@nixpkgs.nixlore.dev>
In-Reply-To: <507836@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836/commits/0150e1894f23407a9766d9a3ac3bb5911b2c0639
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       | 13 ++-
 .../linux/minimal-bootstrap/gcc/latest.nix    | 19 ++++-
 .../linux/minimal-bootstrap/gcc/wrapper.nix   | 81 +++++++++++++++++++
 .../linux/minimal-bootstrap/gcc/wrapper.sh    | 51 ++++++++++++
 .../linux/minimal-bootstrap/gcc/wrappercxx.sh | 57 +++++++++++++
 .../linux/minimal-bootstrap/musl/static.nix   | 13 ++-
 .../linux/minimal-bootstrap/xz/static.nix     |  2 +-
 7 files changed, 225 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.sh
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 5418c6507b4b..6afd5e5f6259 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -154,11 +154,19 @@ lib.makeScope
           gnutar = gnutar-latest;
         };
 
-        gcc-latest = callPackage ./gcc/latest.nix {
+        gcc-latest-unwrapped = callPackage ./gcc/latest.nix {
           gcc = gcc10;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
         };
+        gcc-latest = callPackage ./gcc/wrapper.nix {
+          bash-build = bash;
+          gcc-unwrapped = gcc-latest-unwrapped;
+          targetPlatform = hostPlatform;
+          libc = musl;
+          libgcc = gcc-latest-unwrapped;
+          libstdcxx = gcc-latest-unwrapped;
+        };
 
         gnugrep = callPackage ./gnugrep {
           bash = bash_2_05;
@@ -294,6 +302,7 @@ lib.makeScope
         };
 
         musl-static = callPackage ./musl/static.nix {
+          libgcc = gcc-latest-unwrapped;
           gcc = gcc-latest;
           gnumake = gnumake-musl;
         };
@@ -455,7 +464,7 @@ lib.makeScope
         };
 
         glibc = callPackage ./glibc {
-          gcc = gcc-latest;
+          gcc = gcc-latest-unwrapped;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
           gnugrep = gnugrep-static;
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
index d003f164abad..8abf382e17d6 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
@@ -126,10 +126,12 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
-      --with-native-system-header-dir=/include \
-      --with-sysroot=${musl} \
+      --with-native-system-header-dir=${musl}/include \
+      --with-sysroot=/ \
       --enable-languages=c,c++ \
       --enable-checking=release \
+      --enable-static \
+      --disable-shared \
       --disable-bootstrap \
       --disable-dependency-tracking \
       --disable-libsanitizer \
@@ -144,8 +146,7 @@ bash.runCommand "${pname}-${version}"
       --disable-multilib \
       --disable-nls \
       --disable-plugin \
-      --without-isl \
-      --disable-shared
+      --without-isl
 
     # Build
     make -j $NIX_BUILD_CORES
@@ -155,4 +156,14 @@ bash.runCommand "${pname}-${version}"
 
     # libstdc++ gdb pretty-printers + man pages are unused downstream.
     rm -rf $out/share/gcc-*/python $out/share/man $out/share/info
+
+    if [ -d "$out/lib64" ]; then
+      shopt -s dotglob
+      for lib in $out/lib64/*; do
+        mv --no-clobber "$lib" "$out/lib/"
+      done
+      shopt -u dotglob
+      rm -rf "$out/lib64"
+      ln -s lib "$out/lib64"
+    fi
   ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix
new file mode 100644
index 000000000000..69c0d0f93add
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix
@@ -0,0 +1,81 @@
+{
+  fetchurl,
+  lib,
+  gnutar,
+  xz,
+  bash-build,
+  gnused,
+  targetPlatform,
+  libc,
+  libgcc,
+  libstdcxx,
+  gcc-unwrapped,
+  binutils,
+  bash,
+}:
+let
+  pname = "gcc-wrapper";
+  extraFlags = "-static-libgcc ";
+  # only supports musl for now
+  dynamicLinkerGlob = "${libc}/lib/libc.so";
+in
+bash-build.runCommand "${pname}-${gcc-unwrapped.version}"
+  {
+    inherit pname;
+    version = gcc-unwrapped.version;
+    meta = gcc-unwrapped.meta;
+    nativeBuildInputs = [ gnused ];
+    passthru.unwrapped = gcc-unwrapped;
+  }
+  ''
+    if [[ -z '${dynamicLinkerGlob}' ]]; then
+      echo "Don't know the name of the dynamic linker for platform '${targetPlatform.config}', so guessing instead."
+      dynamicLinker="${libc}/lib/ld*.so.?"
+    else
+      dynamicLinker='${dynamicLinkerGlob}'
+    fi
+    dynamicLinker=($dynamicLinker)
+    case ''${#dynamicLinker[@]} in
+      0) echo "No dynamic linker found for platform '${targetPlatform.config}'.";;
+      1) echo "Using dynamic linker: '$dynamicLinker'";;
+      *) echo "Multiple dynamic linkers found for platform '${targetPlatform.config}'.";;
+    esac
+
+    mkdir -p "$out/bin"
+    for orig in ${gcc-unwrapped}/bin/*gcc ${gcc-unwrapped}/bin/*gcc-${gcc-unwrapped.version}; do
+      sed \
+        -e 's,@bash@,${lib.getExe bash},' \
+        -e "s,@gcc@,$orig," \
+        -e "s,@origname@,$(basename "$orig")," \
+        -e "s,@origdir@,${gcc-unwrapped}/libexec/gcc," \
+        -e "s,@dynlinker@,$dynamicLinker," \
+        -e 's,@libgcc@,${libgcc}/lib/gcc/${targetPlatform.config}/${libgcc.version},' \
+        -e 's,@libc@,${libc}/lib,' \
+        -e 's,@gccinc@,${gcc-unwrapped}/lib/gcc/${targetPlatform.config}/${libgcc.version}/include,' \
+        -e 's,@binutils@,${binutils}/bin,' \
+        -e 's,@extraflags@,${extraFlags},' \
+        '${./wrapper.sh}' > "$out/bin/$(basename "$orig")"
+        chmod +x "$out/bin/$(basename "$orig")"
+    done
+    for orig in ${gcc-unwrapped}/bin/*++; do
+      sed \
+        -e 's,@bash@,${lib.getExe bash},' \
+        -e "s,@gcc@,$orig," \
+        -e "s,@origname@,$(basename "$orig")," \
+        -e "s,@origdir@,${gcc-unwrapped}/libexec/gcc," \
+        -e "s,@dynlinker@,$dynamicLinker," \
+        -e 's,@libgcc@,${libgcc}/lib/gcc/${targetPlatform.config}/${libgcc.version},' \
+        -e 's,@libc@,${libc}/lib,' \
+        -e 's,@libstdcxx@,${libstdcxx}/lib,' \
+        -e 's,@libstdcxxinc@,${libstdcxx}/include/c++/${libstdcxx.version},' \
+        -e 's,@libstdcxxarchinc@,${libstdcxx}/include/c++/${libstdcxx.version}/${targetPlatform.config},' \
+        -e 's,@gccinc@,${gcc-unwrapped}/lib/gcc/${targetPlatform.config}/${libgcc.version}/include,' \
+        -e 's,@binutils@,${binutils}/bin,' \
+        -e 's,@extraflags@,${extraFlags},' \
+        '${./wrappercxx.sh}' > "$out/bin/$(basename "$orig")"
+        chmod +x "$out/bin/$(basename "$orig")"
+    done
+    for orig in ${gcc-unwrapped}/bin/*cpp ${gcc-unwrapped}/bin/*-ar ${gcc-unwrapped}/bin/*-nm ${gcc-unwrapped}/bin/*-ranlib; do
+      ln -s "$orig" "$out/bin/$(basename "$orig")"
+    done
+  ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.sh b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.sh
new file mode 100644
index 000000000000..45720ce02d4a
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.sh
@@ -0,0 +1,51 @@
+#!@bash@
+
+if [ 1 = "$#" ] && [ "x-v" = "x$1" ]; then
+  # HACK! should not pass -Wl if there are no input files, otherwise libtool breaks
+  exec -a "@origname@" @gcc@ -v
+fi
+
+# logic based on pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+# very hacky
+extraRpath=""
+prev=""
+for param in "$@"; do
+  case "$prev" in
+    -L | -B)
+      case "$param" in
+        "$NIX_STORE"/*)
+          extraRpath="$extraRpath -Wl,-rpath,${param}"
+          ;;
+        *)
+          ;;
+      esac
+      ;;
+    *)
+      case "$param" in
+        -L"$NIX_STORE"/* | -B"$NIX_STORE"/*)
+          extraRpath="$extraRpath -Wl,-rpath,${param:2}"
+          ;;
+        "$NIX_STORE"/*.so | "$NIX_STORE"/*.so.*)
+          extraRpath="$extraRpath -Wl,-rpath,${param%/*}"
+          ;;
+        *)
+          ;;
+      esac
+      ;;
+  esac
+  prev="$param"
+done
+
+# Order of -B is very particular. musl detection in gnulib requires that
+# libc/.. comes before libgcc, otherwise libc is assumed to be glibc.
+exec -a "@origname@" @gcc@ -Wl,-dynamic-linker=@dynlinker@ \
+  @extraflags@ \
+  $extraRpath \
+  -Wl,-rpath,@libc@,-rpath,@libgcc@ \
+  -B@libc@/.. \
+  -B@libgcc@ \
+  -B@libc@ \
+  -B@origdir@ \
+  -B@binutils@ \
+  -isystem @gccinc@ \
+  "$@"
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh
new file mode 100644
index 000000000000..c567b0313f08
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh
@@ -0,0 +1,57 @@
+#!@bash@
+
+if [ 1 = "$#" ] && [ "x-v" = "x$1" ]; then
+  # HACK! should not pass -Wl if there are no input files, otherwise libtool breaks
+  exec -a "@origname@" @gcc@ -v
+fi
+
+# logic based on pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+# very hacky
+extraRpath=""
+prev=""
+for param in "$@"; do
+  case "$prev" in
+    -L | -B)
+      case "$param" in
+        "$NIX_STORE"*)
+          extraRpath="$extraRpath -Wl,-rpath,${param}"
+          ;;
+        *)
+          ;;
+      esac
+      ;;
+    *)
+      case "$param" in
+        -L"$NIX_STORE"/* | -B"$NIX_STORE"/*)
+          extraRpath="$extraRpath -Wl,-rpath,${param:2}"
+          ;;
+        "$NIX_STORE"/*.so | "$NIX_STORE"/*.so.*)
+          extraRpath="$extraRpath -Wl,-rpath,${param%/*}"
+          ;;
+        *)
+          ;;
+      esac
+      ;;
+  esac
+  prev="$param"
+done
+
+# Order of -B is very particular. musl detection in gnulib requires that
+# libc/.. comes before libgcc, otherwise libc is assumed to be glibc.
+# Also, libstdcxxinc uses #include_next directives that depend on
+# libc headers, so libstdcxx must come before libc.
+exec -a "@origname@" @gcc@ -Wl,-dynamic-linker=@dynlinker@ \
+  @extraflags@ \
+  $extraRpath \
+  -Wl,-rpath,@libc@,-rpath,@libgcc@,-rpath,@libstdcxx@ \
+  -I @libstdcxxarchinc@ \
+  -I @libstdcxxinc@ \
+  -B@libc@/.. \
+  -B@libc@ \
+  -B@libgcc@ \
+  -B@origdir@ \
+  -B@binutils@ \
+  -B@libstdcxx@ \
+  -isystem @gccinc@ \
+  "$@"
+
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
index e85e86d8de98..27bfc63aa75f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
@@ -13,6 +13,7 @@
   gnutar,
   gzip,
   linux-headers,
+  libgcc,
 }:
 let
   inherit (import ./common.nix { inherit lib; }) pname meta;
@@ -22,6 +23,10 @@ let
     url = "https://musl.libc.org/releases/musl-${version}.tar.gz";
     hash = "sha256-1YX9O2E8ZhUfwySejtRPdwIMtebB5jWmFtP5+CRgUSo=";
   };
+
+  binutilsTargetPrefix = lib.optionalString (
+    hostPlatform.config != buildPlatform.config
+  ) "${hostPlatform.config}-";
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -77,23 +82,23 @@ bash.runCommand "${pname}-${version}"
       src/misc/wordexp.c
 
     # Configure
+    export CC="${binutilsTargetPrefix}gcc -B${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version} -Wl,-rpath,${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version}"
     bash ./configure \
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
-      --syslibdir=$out/lib \
-      --enable-wrapper
+      --syslibdir=$out/lib
 
     # Build
     make -j $NIX_BUILD_CORES
 
     # Install
     make -j $NIX_BUILD_CORES install
-    sed -i 's|/bin/sh|${lib.getExe bash}|' $out/bin/*
+    mkdir -p $out/bin
     ln -s ../lib/libc.so $out/bin/ldd
     ln -s $(ls -d ${linux-headers}/include/* | grep -v scsi\$) $out/include/
 
     # Strip
     # Ignore failures, because strip may fail on non-elf files.
-    find $out/{bin,lib} -type f -exec strip --strip-debug {} + || true
+    find $out/{bin,lib} -type f -exec ${binutilsTargetPrefix}strip --strip-debug {} + || true
   ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix
index c663c4cf04f8..707cec7369e3 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix
@@ -39,7 +39,7 @@ bash.runCommand "${pname}-${version}"
       gzip
     ];
 
-    disallowedReferences = [ musl ];
+    disallowedReferences = [ gcc ];
 
     passthru.tests.get-version =
       result:
