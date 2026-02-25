From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] minimal-bootstrap: refactor for early cross-compilation
Date: Wed, 25 Feb 2026 18:19:04 +0000
Message-ID: <494106.patch.bfd6abe00a9c@nixpkgs.nixlore.dev>
In-Reply-To: <494106@nixpkgs.nixlore.dev>
References: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106/commits/bfd6abe00a9c69b60221ef3d0e680c8f7c1a2d01
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../minimal-bootstrap/binutils/default.nix    |  40 +-
 .../minimal-bootstrap/buildbuildbuild.nix     | 365 ++++++++++
 .../minimal-bootstrap/buildbuildhost.nix      |  85 +++
 .../linux/minimal-bootstrap/buildhosthost.nix | 230 +++++++
 .../linux/minimal-bootstrap/default.nix       | 647 +++---------------
 .../linux/minimal-bootstrap/gcc/common.nix    |  50 ++
 .../linux/minimal-bootstrap/gcc/libgcc.nix    |   3 +-
 .../linux/minimal-bootstrap/gcc/libstdcxx.nix |   9 +-
 .../linux/minimal-bootstrap/gcc/wrapper.nix   |  15 +-
 pkgs/stdenv/linux/stage0.nix                  |  25 +-
 pkgs/top-level/all-packages.nix               |  38 +-
 11 files changed, 909 insertions(+), 598 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/buildbuildbuild.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/buildbuildhost.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/buildhosthost.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
index b87911c27e31..1d7228da57c6 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPlatform,
   hostPlatform,
+  targetPlatform,
   fetchurl,
   bash,
   coreutils,
@@ -13,9 +14,10 @@
   diffutils,
   gnutar,
   xz,
-  tinycc,
+  tinycc ? null,
+  gcc ? null,
+  binutils ? null,
 }:
-
 let
   # Based on https://github.com/ZilchOS/bootstrap-from-tcc/blob/2e0c68c36b3437386f786d619bc9a16177f2e149/using-nix/2a1-static-binutils.nix
   inherit (import ./common.nix { inherit lib; }) meta;
@@ -34,10 +36,17 @@ let
     ./fix-tinycc-attribute.patch
   ];
 
+  enableShared = !hostPlatform.isStatic;
+  targetPrefix = lib.optionalString (
+    targetPlatform.config != hostPlatform.config
+  ) "${targetPlatform.config}-";
+
   configureFlags = [
     "--prefix=${placeholder "out"}"
     "--build=${buildPlatform.config}"
     "--host=${hostPlatform.config}"
+    "--target=${targetPlatform.config}"
+    "--program-prefix=${targetPrefix}"
     "--with-sysroot=/"
     "--disable-dependency-tracking"
     "--disable-nls"
@@ -56,14 +65,28 @@ let
     "--with-lib-path=:"
     "--disable-gold"
     "--disable-plugins"
-  ];
+  ]
+  ++ (
+    if enableShared then
+      [
+        "--enable-shared"
+        "--disable-static"
+      ]
+    else
+      [
+        "--disable-shared"
+        "--enable-static"
+      ]
+  );
+
+  cc = if gcc != null then "gcc" else "${lib.getExe' tinycc.compiler "tcc"} -B ${tinycc.libs}/lib";
+  ar = if binutils != null then "ar" else "${lib.getExe' tinycc.compiler "tcc"} -ar";
 in
 bash.runCommand "${pname}-${version}"
   {
     inherit pname version meta;
 
     nativeBuildInputs = [
-      tinycc.compiler
       gnumake
       gnupatch
       gnused
@@ -72,7 +95,10 @@ bash.runCommand "${pname}-${version}"
       diffutils
       gnutar
       xz
-    ];
+    ]
+    ++ lib.optional (tinycc != null) tinycc.compiler
+    ++ lib.optional (gcc != null) gcc
+    ++ lib.optional (binutils != null) binutils;
 
     passthru.tests.get-version =
       result:
@@ -101,8 +127,8 @@ bash.runCommand "${pname}-${version}"
     export PATH="$(pwd)/aliases/:$PATH"
 
     # Configure
-    export CC="tcc -B ${tinycc.libs}/lib"
-    export AR="tcc -ar"
+    export CC="${cc}"
+    export AR="${ar}"
     export lt_cv_sys_max_cmd_len=32768
 
     export CFLAGS="-D__LITTLE_ENDIAN__=1"
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/buildbuildbuild.nix b/pkgs/os-specific/linux/minimal-bootstrap/buildbuildbuild.nix
new file mode 100644
index 000000000000..9960cc6f5c9e
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/buildbuildbuild.nix
@@ -0,0 +1,365 @@
+{
+  lib,
+  config,
+  buildPlatform,
+  fetchurl,
+  checkMeta,
+}:
+lib.makeScope
+  # Prevent using top-level attrs to protect against introducing dependency on
+  # non-bootstrap packages by mistake. Any top-level inputs must be explicitly
+  # declared here.
+  (
+    extra:
+    lib.callPackageWith (
+      {
+        inherit
+          lib
+          config
+          fetchurl
+          checkMeta
+          ;
+        buildPlatform = buildPlatform;
+        hostPlatform = buildPlatform;
+        targetPlatform = buildPlatform;
+      }
+      // extra
+    )
+  )
+  (
+    self: with self; {
+      bash_2_05 = callPackage ./bash/2.nix { tinycc = tinycc-mes; };
+
+      bash = callPackage ./bash {
+        bootBash = bash_2_05;
+        tinycc = tinycc-musl;
+        coreutils = coreutils-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      binutils = callPackage ./binutils {
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+        gcc = null;
+        binutils = null;
+      };
+
+      bison = callPackage ./bison {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
+      bzip2 = callPackage ./bzip2 {
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      coreutils = callPackage ./coreutils { tinycc = tinycc-mes; };
+
+      coreutils-musl = callPackage ./coreutils/musl.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      diffutils = callPackage ./diffutils {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      findutils = callPackage ./findutils {
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      gawk-mes = callPackage ./gawk/mes.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+        gnused = gnused-mes;
+      };
+
+      gawk = callPackage ./gawk {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+        bootGawk = gawk-mes;
+      };
+
+      gcc46 = callPackage ./gcc/4.6.nix {
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      gcc46-cxx = callPackage ./gcc/4.6.cxx.nix {
+        gcc = gcc46;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      gcc10-unwrapped = callPackage ./gcc/10.nix {
+        gcc = gcc46-cxx;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+      gcc10 = callPackage ./gcc/wrapper.nix {
+        gcc-unwrapped = gcc10-unwrapped;
+        bash-build = bash;
+        libc = musl;
+        libgcc = gcc10-unwrapped;
+        libstdcxx = gcc10-unwrapped;
+      };
+
+      gcc-unwrapped = callPackage ./gcc/ng.nix {
+        binutils-buildbuild = binutils;
+        binutils-buildtarget = binutils;
+        binutils-hosttarget = binutils;
+        gcc = gcc10;
+        gcc-buildbuild = gcc10;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+        libc-headers = musl;
+        libc = musl;
+      };
+
+      gcc-latest = callPackage ./gcc/wrapper.nix {
+        bash-build = bash;
+        libc = musl;
+      };
+
+      libbacktrace = callPackage ./gcc/libbacktrace.nix {
+        gcc = gcc10;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
+      libiberty = callPackage ./gcc/libiberty.nix {
+        gcc = gcc10;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
+      libgcc = callPackage ./gcc/libgcc.nix {
+        binutils-buildbuild = binutils;
+        gcc-buildbuild = gcc10;
+        gcc = gcc-unwrapped;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+        enableShared = false;
+        libc = musl;
+        libc-headers = musl;
+      };
+
+      libgmp = callPackage ./gcc/gmp.nix {
+        gcc-buildbuild = gcc10;
+        gcc = gcc10;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
+      libmpc = callPackage ./gcc/mpc.nix {
+        gcc = gcc10;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
+      libmpfr = callPackage ./gcc/mpfr.nix {
+        gcc = gcc10;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
+      libstdcxx = callPackage ./gcc/libstdcxx.nix {
+        gcc = gcc-unwrapped;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+        libc = musl;
+      };
+
+      linux-headers = callPackage ./linux-headers {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
+      gnugrep = callPackage ./gnugrep {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+      };
+
+      gnum4 = callPackage ./gnum4 {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
+      gnumake = callPackage ./gnumake { tinycc = tinycc-bootstrappable; };
+
+      gnumake-musl = callPackage ./gnumake/musl.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gawk = gawk-mes;
+        gnumakeBoot = gnumake;
+      };
+
+      gnupatch = callPackage ./gnupatch { tinycc = tinycc-mes; };
+
+      gnused = callPackage ./gnused {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnused = gnused-mes;
+      };
+
+      gnused-mes = callPackage ./gnused/mes.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-bootstrappable;
+      };
+
+      gnutar = callPackage ./gnutar/mes.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+        gnused = gnused-mes;
+      };
+
+      # FIXME: better package naming scheme
+      gnutar-latest = callPackage ./gnutar/latest.nix {
+        gcc = gcc46;
+        gnumake = gnumake-musl;
+        gnutarBoot = gnutar-musl;
+      };
+
+      gnutar-musl = callPackage ./gnutar/musl.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnused = gnused-mes;
+      };
+
+      gzip = callPackage ./gzip {
+        bash = bash_2_05;
+        tinycc = tinycc-bootstrappable;
+        gnused = gnused-mes;
+      };
+
+      heirloom = callPackage ./heirloom {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+      };
+
+      heirloom-devtools = callPackage ./heirloom-devtools { tinycc = tinycc-mes; };
+
+      ln-boot = callPackage ./ln-boot { };
+
+      mes = callPackage ./mes { };
+
+      mes-libc = callPackage ./mes/libc.nix { };
+
+      musl-tcc-intermediate = callPackage ./musl/tcc.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-mes;
+        gnused = gnused-mes;
+      };
+
+      musl-tcc = callPackage ./musl/tcc.nix {
+        bash = bash_2_05;
+        tinycc = tinycc-musl-intermediate;
+        gnused = gnused-mes;
+      };
+
+      musl = callPackage ./musl {
+        gcc = gcc46;
+        gnumake = gnumake-musl;
+      };
+
+      python = callPackage ./python {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
+      stage0-posix = callPackage ./stage0-posix { };
+
+      inherit (self.stage0-posix)
+        kaem
+        m2libc
+        mescc-tools
+        mescc-tools-extra
+        ;
+
+      tinycc-bootstrappable = lib.recurseIntoAttrs (callPackage ./tinycc/bootstrappable.nix { });
+
+      tinycc-mes = lib.recurseIntoAttrs (callPackage ./tinycc/mes.nix { });
+
+      tinycc-musl-intermediate = lib.recurseIntoAttrs (
+        callPackage ./tinycc/musl.nix {
+          bash = bash_2_05;
+          musl = musl-tcc-intermediate;
+          tinycc = tinycc-mes;
+        }
+      );
+
+      tinycc-musl = lib.recurseIntoAttrs (
+        callPackage ./tinycc/musl.nix {
+          bash = bash_2_05;
+          musl = musl-tcc;
+          tinycc = tinycc-musl-intermediate;
+        }
+      );
+
+      xz = callPackage ./xz {
+        bash = bash_2_05;
+        tinycc = tinycc-musl;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-musl;
+      };
+
+      zlib = callPackage ./zlib {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
+      inherit (callPackage ./utils.nix { }) derivationWithMeta writeTextFile writeText;
+      test = kaem.runCommand "minimal-bootstrap-test" { } ''
+        echo ${bash.tests.get-version}
+        echo ${bash_2_05.tests.get-version}
+        echo ${binutils.tests.get-version}
+        echo ${bison.tests.get-version}
+        echo ${bzip2.tests.get-version}
+        echo ${coreutils-musl.tests.get-version}
+        echo ${diffutils.tests.get-version}
+        echo ${findutils.tests.get-version}
+        echo ${gawk.tests.get-version}
+        echo ${gawk-mes.tests.get-version}
+        echo ${gcc46.tests.get-version}
+        echo ${gcc46-cxx.tests.hello-world}
+        echo ${gcc10.tests.hello-world}
+        echo ${gcc-latest.tests.hello-world}
+        echo ${gnugrep.tests.get-version}
+        echo ${gnum4.tests.get-version}
+        echo ${gnumake-musl.tests.get-version}
+        echo ${gnused.tests.get-version}
+        echo ${gnused-mes.tests.get-version}
+        echo ${gnutar.tests.get-version}
+        echo ${gnutar-latest.tests.get-version}
+        echo ${gnutar-musl.tests.get-version}
+        echo ${gzip.tests.get-version}
+        echo ${heirloom.tests.get-version}
+        echo ${mes.compiler.tests.get-version}
+        echo ${musl.tests.hello-world}
+        echo ${python.tests.get-version}
+        echo ${tinycc-mes.compiler.tests.chain}
+        echo ${tinycc-musl.compiler.tests.hello-world}
+        echo ${xz.tests.get-version}
+        mkdir ''${out}
+      '';
+    }
+  )
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/buildbuildhost.nix b/pkgs/os-specific/linux/minimal-bootstrap/buildbuildhost.nix
new file mode 100644
index 000000000000..46e15ef7b00a
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/buildbuildhost.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  config,
+  buildBuildBuildPackages,
+  buildHostHostPackages,
+  buildPlatform,
+  hostPlatform,
+  fetchurl,
+  checkMeta,
+}:
+lib.makeScope
+  # Prevent using top-level attrs to protect against introducing dependency on
+  # non-bootstrap packages by mistake. Any top-level inputs must be explicitly
+  # declared here.
+  (
+    extra:
+    lib.callPackageWith (
+      {
+        inherit
+          lib
+          config
+          fetchurl
+          checkMeta
+          ;
+        buildPlatform = buildPlatform;
+        hostPlatform = buildPlatform;
+        targetPlatform = hostPlatform;
+
+        inherit (buildBuildBuildPackages)
+          bash
+          coreutils
+          musl
+          gnupatch
+          gnused
+          gnugrep
+          gawk
+          diffutils
+          findutils
+          xz
+          gzip
+          bzip2
+          libgmp
+          libmpfr
+          libmpc
+          libiberty
+          libbacktrace
+          ;
+        gnumake = buildBuildBuildPackages.gnumake-musl;
+        gnutar = buildBuildBuildPackages.gnutar-latest;
+      }
+      // extra
+    )
+  )
+  (
+    self: with self; {
+      binutils = callPackage ./binutils {
+        tinycc = null;
+        gcc = buildBuildBuildPackages.gcc-latest;
+        binutils = buildBuildBuildPackages.binutils;
+      };
+      gcc-unwrapped = callPackage ./gcc/ng.nix {
+        binutils-buildbuild = buildBuildBuildPackages.binutils;
+        binutils-buildtarget = binutils;
+        binutils-hosttarget = binutils;
+        gcc = buildBuildBuildPackages.gcc-latest;
+        gcc-buildbuild = buildBuildBuildPackages.gcc-latest;
+        libc-headers = buildHostHostPackages.libc-headers;
+        libc = buildBuildBuildPackages.musl;
+      };
+      gcc = callPackage ./gcc/wrapper.nix {
+        bash-build = buildBuildBuildPackages.bash;
+        bash = buildBuildBuildPackages.bash;
+        libc = buildHostHostPackages.libc;
+        libgcc = buildHostHostPackages.libgcc;
+        libstdcxx = buildHostHostPackages.libstdcxx;
+      };
+
+      inherit (callPackage ./utils.nix { }) derivationWithMeta writeTextFile writeText;
+      test = bash.runCommand "minimal-bootstrap-test" { } ''
+        echo ${binutils.tests.get-version}
+        echo ${gcc.tests.hello-world}
+        mkdir ''${out}
+      '';
+    }
+  )
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/buildhosthost.nix b/pkgs/os-specific/linux/minimal-bootstrap/buildhosthost.nix
new file mode 100644
index 000000000000..a62356c085c0
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/buildhosthost.nix
@@ -0,0 +1,230 @@
+{
+  lib,
+  config,
+  buildPlatform,
+  hostPlatform,
+  fetchurl,
+  buildBuildBuildPackages,
+  buildBuildHostPackages,
+  checkMeta,
+}:
+lib.makeScope
+  # Prevent using top-level attrs to protect against introducing dependency on
+  # non-bootstrap packages by mistake. Any top-level inputs must be explicitly
+  # declared here.
+  (
+    extra:
+    lib.callPackageWith (
+      {
+        inherit
+          lib
+          config
+          fetchurl
+          checkMeta
+          ;
+        buildPlatform = buildPlatform;
+        hostPlatform = hostPlatform;
+        targetPlatform = hostPlatform;
+        inherit (buildBuildBuildPackages)
+          bash
+          coreutils
+          gnupatch
+          gnused
+          gnugrep
+          gawk
+          diffutils
+          findutils
+          xz
+          gzip
+          bzip2
+          ;
+        gnumake = buildBuildBuildPackages.gnumake-musl;
+        gnutar = buildBuildBuildPackages.gnutar-latest;
+        binutils = buildBuildHostPackages.binutils;
+      }
+      // extra
+    )
+  )
+  (
+    self: with self; {
+      bash-static = callPackage ./bash/static.nix {
+        gcc-buildbuild = buildBuildBuildPackages.gcc-latest;
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      binutils-static = callPackage ./binutils/static.nix {
+        gcc-buildbuild = buildBuildBuildPackages.gcc-latest;
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      bzip2-static = callPackage ./bzip2/static.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      coreutils-static = callPackage ./coreutils/static.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      diffutils-static = callPackage ./diffutils/static.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      findutils-static = callPackage ./findutils/static.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      gawk-static = callPackage ./gawk/static.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      libc =
+        if hostPlatform.isMusl then
+          callPackage ./musl/static.nix {
+            gcc = buildBuildHostPackages.gcc-unwrapped;
+            libgcc = libgcc-static;
+          }
+        else
+          callPackage ./glibc/default.nix {
+            binutils = buildBuildHostPackages.binutils;
+            bison = buildBuildBuildPackages.bison;
+            gcc = buildBuildHostPackages.gcc-unwrapped;
+            python = buildBuildBuildPackages.python;
+            libgcc = libgcc-static;
+          };
+
+      libbacktrace = callPackage ./gcc/libbacktrace.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      libiberty = callPackage ./gcc/libiberty.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      libgcc-static = callPackage ./gcc/libgcc.nix {
+        enableShared = false;
+        libc = null;
+        libgmp = buildBuildBuildPackages.libgmp;
+        libmpc = buildBuildBuildPackages.libmpc;
+        libmpfr = buildBuildBuildPackages.libmpfr;
+        libiberty = buildBuildBuildPackages.libiberty;
+        binutils-buildbuild = buildBuildBuildPackages.binutils;
+        gcc-buildbuild = buildBuildBuildPackages.gcc-latest;
+        gcc = buildBuildHostPackages.gcc-unwrapped;
+      };
+
+      libgcc = callPackage ./gcc/libgcc.nix {
+        enableShared = true;
+        libgmp = buildBuildBuildPackages.libgmp;
+        libmpc = buildBuildBuildPackages.libmpc;
+        libmpfr = buildBuildBuildPackages.libmpfr;
+        libiberty = buildBuildBuildPackages.libiberty;
+        binutils-buildbuild = buildBuildBuildPackages.binutils;
+        gcc-buildbuild = buildBuildBuildPackages.gcc-latest;
+        gcc = buildBuildHostPackages.gcc-unwrapped;
+      };
+
+      libgmp = callPackage ./gcc/gmp.nix {
+        gcc-buildbuild = buildBuildBuildPackages.gcc-latest;
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      libmpc = callPackage ./gcc/mpc.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      libmpfr = callPackage ./gcc/mpfr.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      libstdcxx = callPackage ./gcc/libstdcxx.nix {
+        gcc = buildBuildHostPackages.gcc-unwrapped;
+      };
+
+      gcc-unwrapped = callPackage ./gcc/ng.nix {
+        binutils-buildbuild = buildBuildBuildPackages.binutils;
+        binutils-buildtarget = buildBuildHostPackages.binutils;
+        binutils-hosttarget = binutils-static;
+        gcc = buildBuildHostPackages.gcc;
+        gcc-buildbuild = buildBuildBuildPackages.gcc-latest;
+      };
+
+      gcc = callPackage ./gcc/wrapper.nix {
+        binutils = binutils-static;
+        bash-build = buildBuildBuildPackages.bash;
+        bash = bash-static;
+        libc = libc;
+      };
+
+      gnugrep-static = callPackage ./gnugrep/static.nix {
+        bash-build = buildBuildBuildPackages.bash;
+        bash = bash-static;
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      gnumake-static = callPackage ./gnumake/static.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      gnupatch-static = callPackage ./gnupatch/static.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      gnused-static = callPackage ./gnused/static.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      gnutar-static = callPackage ./gnutar/static.nix {
+        gcc = buildBuildHostPackages.gcc;
+        gnutarBoot = buildBuildBuildPackages.gnutar-musl;
+      };
+
+      gzip-static = callPackage ./gzip/static.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      libc-headers =
+        if hostPlatform.isMusl then
+          callPackage ./musl/headers.nix {
+            gcc = buildBuildBuildPackages.gcc-latest;
+          }
+        else
+          callPackage ./glibc/headers.nix {
+            binutils-build = buildBuildBuildPackages.binutils;
+            bison = buildBuildBuildPackages.bison;
+            gcc = buildBuildBuildPackages.gcc-latest;
+            python = buildBuildBuildPackages.python;
+          };
+
+      linux-headers = callPackage ./linux-headers {
+        gcc = buildBuildBuildPackages.gcc-latest;
+      };
+
+      patchelf-static = callPackage ./patchelf/static.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      xz-static = callPackage ./xz/static.nix {
+        gcc = buildBuildHostPackages.gcc;
+      };
+
+      inherit (callPackage ./utils.nix { }) derivationWithMeta writeTextFile writeText;
+      test = bash.runCommand "minimal-bootstrap-test" { } ''
+        echo ${bash-static.tests.get-version}
+        echo ${binutils-static.tests.get-version}
+        echo ${bzip2-static.tests.get-version}
+        echo ${coreutils-static.tests.get-version}
+        echo ${diffutils-static.tests.get-version}
+        echo ${findutils-static.tests.get-version}
+        echo ${gawk-static.tests.get-version}
+        echo ${gnugrep-static.tests.get-version}
+        echo ${gnumake-static.tests.get-version}
+        echo ${gnupatch-static.tests.get-version}
+        echo ${gnused-static.tests.get-version}
+        echo ${gnutar-static.tests.get-version}
+        echo ${gcc.tests.hello-world}
+        echo ${gzip-static.tests.get-version}
+        echo ${patchelf-static.tests.get-version}
+        mkdir ''${out}
+      '';
+    }
+  )
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 6bdd338b364d..62fa09281e0b 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -6,7 +6,41 @@
   fetchurl,
   checkMeta,
 }:
-
+let
+  buildBuildBuildPackages = import ./buildbuildbuild.nix {
+    inherit
+      lib
+      config
+      fetchurl
+      buildPlatform
+      checkMeta
+      ;
+  };
+  buildBuildHostPackages = import ./buildbuildhost.nix {
+    inherit
+      lib
+      config
+      fetchurl
+      buildPlatform
+      hostPlatform
+      buildBuildBuildPackages
+      buildHostHostPackages
+      checkMeta
+      ;
+  };
+  buildHostHostPackages = import ./buildhosthost.nix {
+    inherit
+      lib
+      config
+      fetchurl
+      buildPlatform
+      hostPlatform
+      buildBuildBuildPackages
+      buildBuildHostPackages
+      checkMeta
+      ;
+  };
+in
 lib.makeScope
   # Prevent using top-level attrs to protect against introducing dependency on
   # non-bootstrap packages by mistake. Any top-level inputs must be explicitly
@@ -18,558 +52,73 @@ lib.makeScope
         inherit
           lib
           config
-          buildPlatform
-          hostPlatform
           fetchurl
-          checkMeta
           ;
       }
       // extra
     )
   )
-  (
-    self:
-    with self;
-    (
-      {
-        supportedSystems = [
-          "i686-linux"
-          "x86_64-linux"
+  (self: {
+    inherit buildBuildBuildPackages buildBuildHostPackages buildHostHostPackages;
+    inherit (buildHostHostPackages)
+      bash-static
+      binutils-static
+      bzip2-static
+      coreutils-static
+      diffutils-static
+      findutils-static
+      gawk-static
+      gcc
+      gnugrep-static
+      gnumake-static
+      gnupatch-static
+      gnused-static
+      gnutar-static
+      gzip-static
+      libc
+      linux-headers
+      patchelf-static
+      xz-static
+      ;
+    bash = buildHostHostPackages.bash-static;
+    requisiteTest =
+      let
+        runsOnHost = with buildHostHostPackages; [
+          bash-static
+          binutils-static
+          bzip2-static
+          coreutils-static
+          diffutils-static
+          findutils-static
+          gawk-static
+          gcc
+          gnugrep-static
+          gnumake-static
+          gnupatch-static
+          gnused-static
+          gnutar-static
+          gzip-static
+          patchelf-static
+          xz-static
+
+          libmpfr
+          libgmp
+          libmpc
+          libc
+          libc-headers
+          libiberty
+          libstdcxx
+          libgcc
+          libgcc-static
+          linux-headers
+          gcc-unwrapped
         ];
-
-        bash_2_05 = callPackage ./bash/2.nix { tinycc = tinycc-mes; };
-
-        bash = callPackage ./bash {
-          bootBash = bash_2_05;
-          tinycc = tinycc-musl;
-          coreutils = coreutils-musl;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-musl;
-        };
-
-        bash-static = callPackage ./bash/static.nix {
-          gcc-buildbuild = gcc-latest;
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        binutils = callPackage ./binutils {
-          tinycc = tinycc-musl;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-musl;
-        };
-
-        binutils-static = callPackage ./binutils/static.nix {
-          gcc-buildbuild = gcc-latest;
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        bison = callPackage ./bison {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        bzip2 = callPackage ./bzip2 {
-          tinycc = tinycc-musl;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-musl;
-        };
-
-        bzip2-static = callPackage ./bzip2/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        coreutils = callPackage ./coreutils { tinycc = tinycc-mes; };
-
-        coreutils-musl = callPackage ./coreutils/musl.nix {
-          bash = bash_2_05;
-          tinycc = tinycc-musl;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-musl;
-        };
-        coreutils-static = callPackage ./coreutils/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        diffutils = callPackage ./diffutils {
-          bash = bash_2_05;
-          tinycc = tinycc-musl;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-musl;
-        };
-
-        diffutils-static = callPackage ./diffutils/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        findutils = callPackage ./findutils {
-          tinycc = tinycc-musl;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-musl;
-        };
-
-        findutils-static = callPackage ./findutils/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        gawk-mes = callPackage ./gawk/mes.nix {
-          bash = bash_2_05;
-          tinycc = tinycc-mes;
-          gnused = gnused-mes;
-        };
-
-        gawk = callPackage ./gawk {
-          bash = bash_2_05;
-          tinycc = tinycc-musl;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-musl;
-          bootGawk = gawk-mes;
-        };
-
-        gcc46 = callPackage ./gcc/4.6.nix {
-          tinycc = tinycc-musl;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-musl;
-        };
-
-        gcc46-cxx = callPackage ./gcc/4.6.cxx.nix {
-          gcc = gcc46;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-musl;
-        };
-
-        gcc10-unwrapped = callPackage ./gcc/10.nix {
-          gcc = gcc46-cxx;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-        gcc10 = callPackage ./gcc/wrapper.nix {
-          gcc-unwrapped = gcc10-unwrapped;
-          bash-build = bash;
-          libc = musl;
-          libgcc = gcc10-unwrapped;
-          libstdcxx = gcc10-unwrapped;
-          targetPlatform = hostPlatform;
-          dynamicLinkerGlob = "${musl}/lib/libc.so";
-          staticLibgcc = true;
-        };
-
-        gcc-latest-unwrapped = callPackage ./gcc/ng.nix {
-          binutils-buildbuild = binutils;
-          binutils-buildtarget = binutils;
-          binutils-hosttarget = binutils;
-          gcc = gcc10;
-          gcc-buildbuild = gcc10;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-          libc-headers = musl;
-          libc = musl;
-          targetPlatform = hostPlatform;
-        };
-        gcc-latest = callPackage ./gcc/wrapper.nix {
-          bash-build = bash;
-          gcc-unwrapped = gcc-latest-unwrapped;
-          targetPlatform = hostPlatform;
-          libc = musl;
-          dynamicLinkerGlob = "${musl}/lib/libc.so";
-          staticLibgcc = true;
-        };
-
-        gnugrep = callPackage ./gnugrep {
-          bash = bash_2_05;
-          tinycc = tinycc-mes;
-        };
-
-        gnugrep-static = callPackage ./gnugrep/static.nix {
-          bash-build = bash;
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        gnum4 = callPackage ./gnum4 {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        gnumake = callPackage ./gnumake { tinycc = tinycc-bootstrappable; };
-
-        gnumake-musl = callPackage ./gnumake/musl.nix {
-          bash = bash_2_05;
-          tinycc = tinycc-musl;
-          gawk = gawk-mes;
-          gnumakeBoot = gnumake;
-          # GNU Make's release tarball relies on preserved mtimes for
-          # pregenerated Autotools files.
-          gnutar = gnutar-musl;
-        };
-
-        gnumake-static = callPackage ./gnumake/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        gnupatch = callPackage ./gnupatch { tinycc = tinycc-mes; };
-
-        gnupatch-static = callPackage ./gnupatch/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        gnused = callPackage ./gnused {
-          bash = bash_2_05;
-          tinycc = tinycc-musl;
-          gnused = gnused-mes;
-        };
-
-        gnused-mes = callPackage ./gnused/mes.nix {
-          bash = bash_2_05;
-          tinycc = tinycc-bootstrappable;
-        };
-
-        gnused-static = callPackage ./gnused/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        gnutar = callPackage ./gnutar/mes.nix {
-          bash = bash_2_05;
-          tinycc = tinycc-mes;
-          gnused = gnused-mes;
-        };
-
-        # FIXME: better package naming scheme
-        gnutar-latest = callPackage ./gnutar/latest.nix {
-          gcc = gcc46;
-          gnumake = gnumake-musl;
-          gnutarBoot = gnutar-musl;
-        };
-
-        gnutar-musl = callPackage ./gnutar/musl.nix {
-          bash = bash_2_05;
-          tinycc = tinycc-musl;
-          gnused = gnused-mes;
-        };
-
-        gnutar-static = callPackage ./gnutar/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutarBoot = gnutar-latest;
-        };
-
-        gzip-static = callPackage ./gzip/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        gzip = callPackage ./gzip {
-          bash = bash_2_05;
-          tinycc = tinycc-bootstrappable;
-          gnused = gnused-mes;
-        };
-
-        heirloom = callPackage ./heirloom {
-          bash = bash_2_05;
-          tinycc = tinycc-mes;
-        };
-
-        heirloom-devtools = callPackage ./heirloom-devtools { tinycc = tinycc-mes; };
-
-        libbacktrace = callPackage ./gcc/libbacktrace.nix {
-          gcc = gcc10;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        libgmp = callPackage ./gcc/gmp.nix {
-          gcc-buildbuild = gcc10;
-          gcc = gcc10;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        libiberty = callPackage ./gcc/libiberty.nix {
-          gcc = gcc10;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        libmpc = callPackage ./gcc/mpc.nix {
-          gcc = gcc10;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        libmpfr = callPackage ./gcc/mpfr.nix {
-          gcc = gcc10;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        libgcc = callPackage ./gcc/libgcc.nix {
-          binutils-buildbuild = binutils;
-          gcc-buildbuild = gcc10;
-          gcc = gcc-latest-unwrapped;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-          enableShared = false;
-          libc = musl;
-          libc-headers = musl;
-        };
-
-        libstdcxx = callPackage ./gcc/libstdcxx.nix {
-          gcc = gcc-latest-unwrapped;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-          libc = musl;
-          dynamicLinkerGlob = "${musl}/lib/libc.so";
-          staticLibgcc = true;
-        };
-
-        linux-headers = callPackage ./linux-headers {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        ln-boot = callPackage ./ln-boot { };
-
-        mes = callPackage ./mes { };
-
-        mes-libc = callPackage ./mes/libc.nix { };
-
-        musl-tcc-intermediate = callPackage ./musl/tcc.nix {
-          bash = bash_2_05;
-          tinycc = tinycc-mes;
-          gnused = gnused-mes;
-        };
-
-        musl-tcc = callPackage ./musl/tcc.nix {
-          bash = bash_2_05;
-          tinycc = tinycc-musl-intermediate;
-          gnused = gnused-mes;
-        };
-
-        musl = callPackage ./musl {
-          gcc = gcc46;
-          gnumake = gnumake-musl;
-        };
-
-        musl-headers = callPackage ./musl/headers.nix {
-          gcc = gcc46;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        musl-static = callPackage ./musl/static.nix {
-          libgcc = gcc-latest-unwrapped;
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-        };
-
-        patchelf-static = callPackage ./patchelf/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        python = callPackage ./python {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        stage0-posix = callPackage ./stage0-posix { };
-
-        inherit (self.stage0-posix)
-          kaem
-          m2libc
-          mescc-tools
-          mescc-tools-extra
-          ;
-
-        tinycc-bootstrappable = lib.recurseIntoAttrs (callPackage ./tinycc/bootstrappable.nix { });
-
-        tinycc-mes = lib.recurseIntoAttrs (callPackage ./tinycc/mes.nix { });
-
-        tinycc-musl-intermediate = lib.recurseIntoAttrs (
-          callPackage ./tinycc/musl.nix {
-            bash = bash_2_05;
-            musl = musl-tcc-intermediate;
-            tinycc = tinycc-mes;
-          }
-        );
-
-        tinycc-musl = lib.recurseIntoAttrs (
-          callPackage ./tinycc/musl.nix {
-            bash = bash_2_05;
-            musl = musl-tcc;
-            tinycc = tinycc-musl-intermediate;
-          }
-        );
-
-        gawk-static = callPackage ./gawk/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        xz = callPackage ./xz {
-          bash = bash_2_05;
-          tinycc = tinycc-musl;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-musl;
-        };
-
-        xz-static = callPackage ./xz/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        zlib = callPackage ./zlib {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-
-        inherit (callPackage ./utils.nix { inherit hostPlatform; })
-          derivationWithMeta
-          writeTextFile
-          writeText
-          ;
-
-        tests = {
-          bootstrap-chain = kaem.runCommand "minimal-bootstrap-bootstrap-chain-test" { } ''
-            echo ${bash.tests.get-version}
-            echo ${bash_2_05.tests.get-version}
-            echo ${binutils.tests.get-version}
-            echo ${bison.tests.get-version}
-            echo ${bzip2.tests.get-version}
-            echo ${coreutils-musl.tests.get-version}
-            echo ${diffutils.tests.get-version}
-            echo ${findutils.tests.get-version}
-            echo ${gawk.tests.get-version}
-            echo ${gawk-mes.tests.get-version}
-            echo ${gnugrep.tests.get-version}
-            echo ${gnum4.tests.get-version}
-            echo ${gnumake-musl.tests.get-version}
-            echo ${gnused.tests.get-version}
-            echo ${gnused-mes.tests.get-version}
-            echo ${gnutar.tests.get-version}
-            echo ${gnutar-latest.tests.get-version}
-            echo ${gnutar-musl.tests.get-version}
-            echo ${gzip.tests.get-version}
-            echo ${heirloom.tests.get-version}
-            echo ${mes.compiler.tests.get-version}
-            echo ${musl.tests.hello-world}
-            echo ${python.tests.get-version}
-            echo ${tinycc-mes.compiler.tests.chain}
-            echo ${tinycc-musl.compiler.tests.hello-world}
-            echo ${xz.tests.get-version}
-            mkdir ''${out}
-          '';
-
-          static-tools = kaem.runCommand "minimal-bootstrap-static-tools-test" { } ''
-            echo ${bash-static.tests.get-version}
-            echo ${binutils-static.tests.get-version}
-            echo ${bzip2-static.tests.get-version}
-            echo ${bzip2-static.tests.compress}
-            echo ${coreutils-static.tests.get-version}
-            echo ${diffutils-static.tests.get-version}
-            echo ${findutils-static.tests.get-version}
-            echo ${gawk-static.tests.get-version}
-            echo ${gnugrep-static.tests.get-version}
-            echo ${gnumake-static.tests.get-version}
-            echo ${gnupatch-static.tests.get-version}
-            echo ${gnused-static.tests.get-version}
-            echo ${gnutar-static.tests.get-version}
-            echo ${gzip-static.tests.get-version}
-            echo ${patchelf-static.tests.get-version}
-            echo ${xz-static.tests.get-version}
-            mkdir ''${out}
-          '';
-
-          compiler = kaem.runCommand "minimal-bootstrap-compiler-test" { } (
-            ''
-              echo ${gcc46.tests.get-version}
-              echo ${gcc46-cxx.tests.hello-world}
-              echo ${gcc10.tests.hello-world}
-              echo ${gcc-latest.tests.hello-world}
-            ''
-            + (lib.strings.optionalString (hostPlatform.libc == "glibc") ''
-              echo ${gcc-glibc.tests.hello-world}
-            '')
-            + ''
-              mkdir ''${out}
-            ''
-          );
-
-          full = kaem.runCommand "minimal-bootstrap-test" { } ''
-            echo ${tests.bootstrap-chain}
-            echo ${tests.static-tools}
-            echo ${tests.compiler}
-            mkdir ''${out}
-          '';
-        };
-
-        test = tests.full;
-      }
-      // (lib.optionalAttrs (hostPlatform.libc == "glibc")) {
-        gcc-glibc-unwrapped = callPackage ./gcc/ng.nix {
-          binutils-buildbuild = binutils;
-          binutils-buildtarget = binutils;
-          binutils-hosttarget = binutils-static;
-          gcc = gcc-latest;
-          gcc-buildbuild = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-          libc = glibc;
-          libc-headers = glibc;
-          targetPlatform = hostPlatform;
-        };
-
-        gcc-glibc = callPackage ./gcc/wrapper.nix {
-          bash-build = bash;
-          bash = bash-static;
-          binutils = binutils-static;
-          gcc-unwrapped = gcc-glibc-unwrapped;
-          libc = glibc;
-          targetPlatform = hostPlatform;
-          dynamicLinkerGlob = "${glibc}/lib/ld-linux*.so.2";
-          staticLibgcc = true;
-        };
-
-        glibc = callPackage ./glibc {
-          gcc = gcc-latest-unwrapped;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-          gnugrep = gnugrep-static;
-        };
-
-        glibc-headers = callPackage ./glibc/headers.nix {
-          gcc = gcc-latest;
-          binutils-build = binutils;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
-      }
-    )
-  )
+      in
+      buildBuildBuildPackages.bash.runCommand "test-requisites"
+        {
+          allowedRequisites = runsOnHost;
+        }
+        ''
+          echo ${lib.concatMapStringsSep " " (drv: drv.outPath) runsOnHost} > $out
+        '';
+  })
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/common.nix
index a5b736855e3f..10e82efecd0d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/common.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/common.nix
@@ -52,4 +52,54 @@ in
     teams = [ lib.teams.minimal-bootstrap ];
     platforms = lib.platforms.unix;
   };
+    # adapted from bintools-wrapper
+  dynamicLinkerGlob =
+    targetPlatform: libc:
+    if targetPlatform.libc == "musl" then
+      "${libc}/lib/ld-musl-*"
+    else if targetPlatform.libc == "uclibc" then
+      "${libc}/lib/ld*-uClibc.so.1"
+    else if (targetPlatform.libc == "bionic" && targetPlatform.is32bit) then
+      "/system/bin/linker"
+    else if (targetPlatform.libc == "bionic" && targetPlatform.is64bit) then
+      "/system/bin/linker64"
+    else if targetPlatform.libc == "nblibc" then
+      "${libc}/libexec/ld.elf_so"
+    else if targetPlatform.system == "i686-linux" then
+      "${libc}/lib/ld-linux.so.2"
+    else if targetPlatform.system == "x86_64-linux" then
+      "${libc}/lib/ld-linux-x86-64.so.2"
+    else if targetPlatform.system == "s390x-linux" then
+      "${libc}/lib/ld64.so.1"
+    # ELFv1 (.1) or ELFv2 (.2) ABI
+    else if targetPlatform.isPower64 then
+      "${libc}/lib/ld64.so.*"
+    # ARM with a wildcard, which can be "" or "-armhf".
+    else if (with targetPlatform; isAarch32 && isLinux) then
+      "${libc}/lib/ld-linux*.so.3"
+    else if targetPlatform.system == "aarch64-linux" then
+      "${libc}/lib/ld-linux-aarch64.so.1"
+    else if targetPlatform.system == "powerpc-linux" then
+      "${libc}/lib/ld.so.1"
+    else if targetPlatform.system == "s390-linux" then
+      "${libc}/lib/ld.so.1"
+    else if targetPlatform.system == "s390x-linux" then
+      "${libc}/lib/ld64.so.1"
+    else if targetPlatform.isMips then
+      "${libc}/lib/ld.so.1"
+    # `ld-linux-riscv{32,64}-<abi>.so.1`
+    else if targetPlatform.isRiscV then
+      "${libc}/lib/ld-linux-riscv*.so.1"
+    else if targetPlatform.isLoongArch64 then
+      "${libc}/lib/ld-linux-loongarch*.so.1"
+    else if targetPlatform.isDarwin then
+      "/usr/lib/dyld"
+    else if targetPlatform.isFreeBSD then
+      "${libc}/libexec/ld-elf.so.1"
+    else if targetPlatform.isOpenBSD then
+      "${libc}/libexec/ld.so"
+    else if lib.hasSuffix "pc-gnu" targetPlatform.config then
+      "ld.so.1"
+    else
+      "";
 }
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/libgcc.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libgcc.nix
index d528d87affd5..f2b388367e8f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/libgcc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libgcc.nix
@@ -116,7 +116,8 @@ bash.runCommand "${pname}-${common.version}"
         --disable-libvtv \
         --disable-vtable-verify \
         --with-sysroot=/ \
-        --with-native-system-headers=${libc-headers}/include
+        --with-native-system-headers=${libc-headers}/include \
+        ${lib.optionalString hostPlatform.isGnu "--with-glibc-version=${libc-headers.version}"}
 
       sed -i 's,libgcc.mvars:.*$,libgcc.mvars:,' -i Makefile
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix
index 98f62c338723..3daa91ace6a0 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix
@@ -20,8 +20,6 @@
   bzip2,
   xz,
   libc,
-  dynamicLinkerGlob,
-  staticLibgcc,
 }:
 let
   common = import ./common.nix {
@@ -40,9 +38,7 @@ let
     buildPlatform.config != hostPlatform.config
   ) "${hostPlatform.config}-";
 
-  # FIXME: hack until we have a proper cross-compilation setup in minimal-bootstrap
-  fakeBuildPlatform = lib.replaceString "-gnu" "-musl" buildPlatform.config;
-  fakeHostPlatform = lib.replaceString "-gnu" "-musl" hostPlatform.config;
+  dynamicLinkerGlob = common.dynamicLinkerGlob hostPlatform libc;
 in
 bash.runCommand "${pname}-${common.version}"
   {
@@ -146,7 +142,4 @@ bash.runCommand "${pname}-${common.version}"
       rm -rf "$out/lib64"
       ln -s lib "$out/lib64"
     fi
-
-    # FIXME: hack until we have a proper cross-compilation setup in minimal-bootstrap
-    ln -s "$out/include/c++/${common.version}/${fakeHostPlatform}" "$out/include/c++/${common.version}/${hostPlatform.config}"
   ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix
index cf79c67287bd..7ccf52dd60ef 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix
@@ -13,12 +13,21 @@
   gcc-unwrapped,
   binutils,
   bash,
-  dynamicLinkerGlob,
-  staticLibgcc,
 }:
 let
+  common = import ./common.nix {
+    inherit
+      lib
+      bash
+      fetchurl
+      gnutar
+      xz
+      ;
+  };
   pname = "gcc-wrapper";
-  extraFlags = lib.optionalString staticLibgcc "-static-libgcc ";
+  extraFlags = lib.optionalString (!libgcc.sharedAvailable) "-static-libgcc ";
+  # adapted from bintools-wrapper
+  dynamicLinkerGlob = common.dynamicLinkerGlob targetPlatform libc;
 in
 bash-build.runCommand "${pname}-${gcc-unwrapped.version}"
   {
diff --git a/pkgs/stdenv/linux/stage0.nix b/pkgs/stdenv/linux/stage0.nix
index a9575ea9bb62..6a199498a308 100644
--- a/pkgs/stdenv/linux/stage0.nix
+++ b/pkgs/stdenv/linux/stage0.nix
@@ -18,13 +18,20 @@ let
     lib.warnIfNot versionOk
       "stdenv stage0: minimal-bootstrap.${bootPackage.pname} ${bootPackage.version} is newer than pkgs.${topPackage.pname} ${topPackage.version}"
       versionOk;
+  minbootBuildPlatform = lib.systems.elaborate (
+    {
+      i686-linux = "i686-unknown-linux-musl";
+      x86_64-linux = "x86_64-unknown-linux-musl";
+    }
+    .${localSystem.system} or "x86_64-unknown-linux-musl"
+  );
 in
 if minbootSupported then
   let
     callPackage = lib.callPackageWith { inherit lib config; };
     minimal-bootstrap = lib.recurseIntoAttrs (
       import ../../os-specific/linux/minimal-bootstrap {
-        buildPlatform = localSystem;
+        buildPlatform = minbootBuildPlatform;
         hostPlatform = localSystem;
         inherit lib config;
         fetchurl = import ../../build-support/fetchurl/boot.nix {
@@ -34,20 +41,8 @@ if minbootSupported then
         checkMeta = callPackage ../generic/check-meta.nix { };
       }
     );
-    compilerPackage =
-      if localSystem.libc == "glibc" then
-        minimal-bootstrap.gcc-glibc
-      else if localSystem.libc == "musl" then
-        minimal-bootstrap.gcc-latest
-      else
-        throw "Can't bootstrap on ${localSystem.config}";
-    libcPackage =
-      if localSystem.libc == "glibc" then
-        minimal-bootstrap.glibc
-      else if localSystem.libc == "musl" then
-        minimal-bootstrap.musl-static
-      else
-        throw "Can't bootstrap on ${localSystem.config}";
+    compilerPackage = minimal-bootstrap.gcc;
+    libcPackage = minimal-bootstrap.libc;
   in
   assert minimal-bootstrap.bash-static.passthru.isFromMinBootstrap or false; # sanity check
   {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6823acab098..8770e5e301d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7743,21 +7743,29 @@ with pkgs;
 
   mdadm = mdadm4;
 
-  # minimal-bootstrap packages aren't used for anything but bootstrapping our
-  # stdenv. They should not be used for any other purpose and therefore not
-  # show up in search results or repository tracking services that consume our
-  # packages.json https://github.com/NixOS/nixpkgs/issues/244966
-  minimal-bootstrap = recurseIntoAttrsWith { search = false; } (
-    import ../os-specific/linux/minimal-bootstrap {
-      inherit (stdenv) buildPlatform hostPlatform;
-      inherit lib config;
-      fetchurl = import ../build-support/fetchurl/boot.nix {
-        inherit (stdenv.buildPlatform) system;
-        inherit (config) rewriteURL;
-      };
-      checkMeta = callPackage ../stdenv/generic/check-meta.nix { };
-    }
-  );
+  minimal-bootstrap =
+    let
+      supportedNatively = stdenv.buildPlatform.isMusl && stdenv.buildPlatform.isx86;
+      minbootBuildPlatform = lib.systems.elaborate (
+        {
+          i686-linux = "i686-unknown-linux-musl";
+          x86_64-linux = "x86_64-unknown-linux-musl";
+        }
+        .${stdenv.buildPlatform.system} or "x86_64-unknown-linux-musl"
+      );
+    in
+    recurseIntoAttrs (
+      import ../os-specific/linux/minimal-bootstrap {
+        inherit (stdenv) hostPlatform;
+        buildPlatform = minbootBuildPlatform;
+        inherit lib config;
+        fetchurl = import ../build-support/fetchurl/boot.nix {
+          inherit (minbootBuildPlatform) system;
+          inherit (config) rewriteURL;
+        };
+        checkMeta = callPackage ../stdenv/generic/check-meta.nix { };
+      }
+    );
   minimal-bootstrap-sources =
     callPackage ../os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
       {
