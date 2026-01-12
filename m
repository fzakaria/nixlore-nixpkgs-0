From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] minimal-bootstrap: allow building through pkgsMusl
Date: Mon, 12 Jan 2026 14:28:01 +0000
Message-ID: <479367.patch.3a13f0d49e18@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/3a13f0d49e18bf90104a2ab028488593c839760c
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../minimal-bootstrap/coreutils/musl.nix      |   1 +
 .../linux/minimal-bootstrap/default.nix       | 106 +++++++++---------
 .../linux/minimal-bootstrap/gcc/4.6.cxx.nix   |   9 +-
 .../linux/minimal-bootstrap/gcc/4.6.nix       |   9 +-
 .../linux/minimal-bootstrap/glibc/default.nix |   1 +
 .../minimal-bootstrap/gnused/default.nix      |   9 +-
 6 files changed, 79 insertions(+), 56 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
index b838f63041cd..a06be1c2c8bc 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
@@ -40,6 +40,7 @@ let
 
     # depends on linux/version.h, which is not present at this stage
     "gl_cv_func_copy_file_range=no"
+    "gl_cv_onwards_func_copy_file_range=no"
   ];
 in
 bash.runCommand "${pname}-${version}"
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 7e7add88570f..57d1940e5a61 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -362,55 +362,61 @@ lib.makeScope
       };
 
       inherit (callPackage ./utils.nix { }) derivationWithMeta writeTextFile writeText;
-      test = kaem.runCommand "minimal-bootstrap-test" { } ''
-        echo ${bash.tests.get-version}
-        echo ${bash-static.tests.get-version}
-        echo ${bash_2_05.tests.get-version}
-        echo ${binutils.tests.get-version}
-        echo ${binutils-static.tests.get-version}
-        echo ${bison.tests.get-version}
-        echo ${busybox-static.tests.get-version}
-        echo ${bzip2.tests.get-version}
-        echo ${bzip2-static.tests.get-version}
-        echo ${coreutils-musl.tests.get-version}
-        echo ${coreutils-static.tests.get-version}
-        echo ${diffutils.tests.get-version}
-        echo ${diffutils-static.tests.get-version}
-        echo ${findutils.tests.get-version}
-        echo ${findutils-static.tests.get-version}
-        echo ${gawk.tests.get-version}
-        echo ${gawk-mes.tests.get-version}
-        echo ${gawk-static.tests.get-version}
-        echo ${gcc46.tests.get-version}
-        echo ${gcc46-cxx.tests.hello-world}
-        echo ${gcc10.tests.hello-world}
-        echo ${gcc-latest.tests.hello-world}
-        echo ${gcc-glibc.tests.hello-world}
-        echo ${glibc.tests.hello-world}
-        echo ${gnugrep.tests.get-version}
-        echo ${gnugrep-static.tests.get-version}
-        echo ${gnum4.tests.get-version}
-        echo ${gnumake-musl.tests.get-version}
-        echo ${gnumake-static.tests.get-version}
-        echo ${gnupatch-static.tests.get-version}
-        echo ${gnused.tests.get-version}
-        echo ${gnused-mes.tests.get-version}
-        echo ${gnused-static.tests.get-version}
-        echo ${gnutar.tests.get-version}
-        echo ${gnutar-latest.tests.get-version}
-        echo ${gnutar-musl.tests.get-version}
-        echo ${gnutar-static.tests.get-version}
-        echo ${gzip.tests.get-version}
-        echo ${gzip-static.tests.get-version}
-        echo ${heirloom.tests.get-version}
-        echo ${mes.compiler.tests.get-version}
-        echo ${musl.tests.hello-world}
-        echo ${patchelf-static.tests.get-version}
-        echo ${python.tests.get-version}
-        echo ${tinycc-mes.compiler.tests.chain}
-        echo ${tinycc-musl.compiler.tests.hello-world}
-        echo ${xz.tests.get-version}
-        mkdir ''${out}
-      '';
+      test = kaem.runCommand "minimal-bootstrap-test" { } (
+        ''
+          echo ${bash.tests.get-version}
+          echo ${bash-static.tests.get-version}
+          echo ${bash_2_05.tests.get-version}
+          echo ${binutils.tests.get-version}
+          echo ${binutils-static.tests.get-version}
+          echo ${bison.tests.get-version}
+          echo ${busybox-static.tests.get-version}
+          echo ${bzip2.tests.get-version}
+          echo ${bzip2-static.tests.get-version}
+          echo ${coreutils-musl.tests.get-version}
+          echo ${coreutils-static.tests.get-version}
+          echo ${diffutils.tests.get-version}
+          echo ${diffutils-static.tests.get-version}
+          echo ${findutils.tests.get-version}
+          echo ${findutils-static.tests.get-version}
+          echo ${gawk.tests.get-version}
+          echo ${gawk-mes.tests.get-version}
+          echo ${gawk-static.tests.get-version}
+          echo ${gcc46.tests.get-version}
+          echo ${gcc46-cxx.tests.hello-world}
+          echo ${gcc10.tests.hello-world}
+          echo ${gcc-latest.tests.hello-world}
+          echo ${gnugrep.tests.get-version}
+          echo ${gnugrep-static.tests.get-version}
+          echo ${gnum4.tests.get-version}
+          echo ${gnumake-musl.tests.get-version}
+          echo ${gnumake-static.tests.get-version}
+          echo ${gnupatch-static.tests.get-version}
+          echo ${gnused.tests.get-version}
+          echo ${gnused-mes.tests.get-version}
+          echo ${gnused-static.tests.get-version}
+          echo ${gnutar.tests.get-version}
+          echo ${gnutar-latest.tests.get-version}
+          echo ${gnutar-musl.tests.get-version}
+          echo ${gnutar-static.tests.get-version}
+          echo ${gzip.tests.get-version}
+          echo ${gzip-static.tests.get-version}
+          echo ${heirloom.tests.get-version}
+          echo ${mes.compiler.tests.get-version}
+          echo ${musl.tests.hello-world}
+          echo ${patchelf-static.tests.get-version}
+          echo ${python.tests.get-version}
+          echo ${tinycc-mes.compiler.tests.chain}
+          echo ${tinycc-musl.compiler.tests.hello-world}
+          echo ${xz.tests.get-version}
+        ''
+        + (lib.strings.optionalString (hostPlatform.libc == "glibc") ''
+          echo ${gcc-glibc.tests.hello-world}
+          echo ${glibc.tests.hello-world}
+        '')
+        + ''
+          mkdir ''${out}
+        ''
+      );
     }
   )
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
index bf2b915aac2e..7404bc4e9c24 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
@@ -54,6 +54,11 @@ let
     # Remove hardcoded NATIVE_SYSTEM_HEADER_DIR
     ./no-system-headers.patch
   ];
+
+  # config.sub was generated with outdated autotools, which get confused by
+  # 4-component target tuples
+  fakeBuildPlatform = lib.strings.removeSuffix "-musl" buildPlatform.config;
+  fakeHostPlatform = lib.strings.removeSuffix "-musl" hostPlatform.config;
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -132,8 +137,8 @@ bash.runCommand "${pname}-${version}"
 
     bash ./configure \
       --prefix=$out \
-      --build=${buildPlatform.config} \
-      --host=${hostPlatform.config} \
+      --build=${fakeBuildPlatform} \
+      --host=${fakeHostPlatform} \
       --with-native-system-header-dir=${musl}/include \
       --with-build-sysroot=${musl} \
       --enable-languages=c,c++ \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix
index ae29539e82be..7814fc9b1bc1 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.nix
@@ -52,6 +52,11 @@ let
     # Remove hardcoded NATIVE_SYSTEM_HEADER_DIR
     ./no-system-headers.patch
   ];
+
+  # config.sub was generated with outdated autotools, which get confused by
+  # 4-component target tuples
+  fakeBuildPlatform = lib.strings.removeSuffix "-musl" buildPlatform.config;
+  fakeHostPlatform = lib.strings.removeSuffix "-musl" hostPlatform.config;
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -115,8 +120,8 @@ bash.runCommand "${pname}-${version}"
 
     bash ./configure \
       --prefix=$out \
-      --build=${buildPlatform.config} \
-      --host=${hostPlatform.config} \
+      --build=${fakeBuildPlatform} \
+      --host=${fakeHostPlatform} \
       --with-native-system-header-dir=${tinycc.libs}/include \
       --with-build-sysroot=${tinycc.libs}/include \
       --disable-bootstrap \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
index 65e9dfc4e245..15680da46757 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
@@ -33,6 +33,7 @@ let
       i686-linux = "ld-linux";
     }
     .${buildPlatform.system};
+
 in
 bash.runCommand "${pname}-${version}"
   {
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnused/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnused/default.nix
index 84d35be7784b..c25aea845b58 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnused/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnused/default.nix
@@ -22,6 +22,11 @@ let
     url = "mirror://gnu/sed/sed-${version}.tar.gz";
     hash = "sha256-20XNY/0BDmUFN9ZdXfznaJplJ0UjZgbl5ceCk3Jn2YM=";
   };
+
+  # config.sub was generated with outdated autotools, which get confused by
+  # 4-component target tuples
+  fakeBuildPlatform = lib.strings.removeSuffix "-musl" buildPlatform.config;
+  fakeHostPlatform = lib.strings.removeSuffix "-musl" hostPlatform.config;
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -52,8 +57,8 @@ bash.runCommand "${pname}-${version}"
     export CC="tcc -B ${tinycc.libs}/lib"
     export LD=tcc
     ./configure \
-      --build=${buildPlatform.config} \
-      --host=${hostPlatform.config} \
+      --build=${fakeBuildPlatform} \
+      --host=${fakeHostPlatform} \
       --disable-shared \
       --disable-nls \
       --disable-dependency-tracking \
