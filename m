From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql97: init at 9.7.2
Date: Thu, 15 Oct 2026 04:53:33 +0000
Message-ID: <574249.patch.55f87c8fd0e4@nixpkgs.nixlore.dev>
In-Reply-To: <574249@nixpkgs.nixlore.dev>
References: <574249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574249/commits/55f87c8fd0e41162c3354db7f02a18c606e47c1e
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MySQL 9.7 is the next long-term support (LTS) release after 8.4.

https://dev.mysql.com/doc/relnotes/mysql/9.7/en/news-9-7-0.html
https://dev.mysql.com/doc/relnotes/mysql/9.7/en/news-9-7-2.html

Assisted-by: Claude-Code
---
 nixos/tests/mysql/common.nix                  |   2 +-
 .../my/mysql97/no-force-outline-atomics.patch |  24 +++
 pkgs/by-name/my/mysql97/package.nix           | 172 ++++++++++++++++++
 3 files changed, 197 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/my/mysql97/no-force-outline-atomics.patch
 create mode 100644 pkgs/by-name/my/mysql97/package.nix

diff --git a/nixos/tests/mysql/common.nix b/nixos/tests/mysql/common.nix
index 37500edc61d8..0ab7fe7cb5fe 100644
--- a/nixos/tests/mysql/common.nix
+++ b/nixos/tests/mysql/common.nix
@@ -4,7 +4,7 @@
     import ../../../pkgs/servers/sql/mariadb pkgs
   );
   mysqlPackages = {
-    inherit (pkgs) mysql84;
+    inherit (pkgs) mysql84 mysql97;
   };
   perconaPackages = {
     inherit (pkgs) percona-server_8_4;
diff --git a/pkgs/by-name/my/mysql97/no-force-outline-atomics.patch b/pkgs/by-name/my/mysql97/no-force-outline-atomics.patch
new file mode 100644
index 000000000000..a716a4f7f481
--- /dev/null
+++ b/pkgs/by-name/my/mysql97/no-force-outline-atomics.patch
@@ -0,0 +1,24 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 727d66011f9..acae1aada57 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1338,19 +1338,6 @@ IF(UNIX AND MY_COMPILER_IS_GNU_OR_CLANG
+   ENDIF()
+ ENDIF()
+ 
+-# For aarch64 some sub-architectures support LSE atomics and some don't. Thus,
+-# compiling for the common denominator (-march=armv8-a) means LSE is not used.
+-# The -moutline-atomics switch enables run-time detection of LSE support.
+-# There are compilers (gcc 9.3.1 for example) which support this switch, but
+-# do not enable it by default, even though it seems to help. So, we force it.
+-IF(CMAKE_SYSTEM_PROCESSOR STREQUAL "aarch64")
+-  MY_CHECK_CXX_COMPILER_FLAG( "-moutline-atomics" HAVE_OUTLINE_ATOMICS)
+-  IF(HAVE_OUTLINE_ATOMICS)
+-    STRING_APPEND(CMAKE_C_FLAGS   " -moutline-atomics")
+-    STRING_APPEND(CMAKE_CXX_FLAGS " -moutline-atomics")
+-  ENDIF()
+-ENDIF()
+-
+ IF(LINUX)
+   OPTION(LINK_RANDOMIZE "Randomize the order of all symbols in the binary" OFF)
+   SET(LINK_RANDOMIZE_SEED "mysql"
diff --git a/pkgs/by-name/my/mysql97/package.nix b/pkgs/by-name/my/mysql97/package.nix
new file mode 100644
index 000000000000..58c17dca2f55
--- /dev/null
+++ b/pkgs/by-name/my/mysql97/package.nix
@@ -0,0 +1,172 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  bison,
+  cmake,
+  pkg-config,
+  icu,
+  libedit,
+  libevent,
+  lz4,
+  ncurses,
+  openssl,
+  protobuf_21,
+  re2,
+  readline,
+  zlib,
+  zstd,
+  libfido2,
+  cctools,
+  darwin,
+  numactl,
+  libtirpc,
+  rpcsvc-proto,
+  curl,
+  nixosTests,
+}:
+
+let
+  common = finalAttrs: {
+
+    version = "9.7.2";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchurl {
+      url = "https://dev.mysql.com/get/Downloads/MySQL-${lib.versions.majorMinor finalAttrs.version}/mysql-${finalAttrs.version}.tar.gz";
+      hash = "sha256-5aZ2x8tzc43G6jPbIJOAbr1RK2KaE5uJf8q2j82BqqQ=";
+    };
+
+    patches = [
+      ./no-force-outline-atomics.patch # Do not force compilers to turn on -moutline-atomics switch
+    ];
+
+    ## NOTE: MySQL upstream frequently twiddles the invocations of libtool. When updating, you might proactively grep for libtool references.
+    postPatch = ''
+      substituteInPlace cmake/libutils.cmake --replace /usr/bin/libtool libtool
+      substituteInPlace cmake/os/Darwin.cmake --replace /usr/bin/libtool libtool
+    '';
+    nativeBuildInputs = [
+      bison
+      cmake
+      pkg-config
+      protobuf_21
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cctools
+      darwin.developer_cmds
+      darwin.DarwinTools
+    ];
+
+    buildInputs = [
+      (curl.override { inherit openssl; })
+      icu
+      libedit
+      libevent
+      lz4
+      ncurses
+      openssl
+      protobuf_21
+      re2
+      readline
+      zlib
+      zstd
+      libfido2
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      numactl
+      libtirpc
+    ];
+
+    outputs = [
+      "out"
+      "static"
+      "man"
+    ];
+
+    cmakeFlags = [
+      "-DFORCE_UNSUPPORTED_COMPILER=1" # To configure on Darwin.
+      "-DWITH_ROUTER=OFF" # It may be packaged separately.
+      "-DWITH_SYSTEM_LIBS=ON"
+      "-DWITH_UNIT_TESTS=OFF"
+      "-DMYSQL_UNIX_ADDR=/run/mysqld/mysqld.sock"
+      "-DMYSQL_DATADIR=/var/lib/mysql"
+      "-DINSTALL_INFODIR=share/mysql/docs"
+      "-DINSTALL_MANDIR=share/man"
+      "-DINSTALL_PLUGINDIR=lib/mysql/plugin"
+      "-DINSTALL_INCLUDEDIR=include/mysql"
+      "-DINSTALL_DOCREADMEDIR=share/mysql"
+      "-DINSTALL_SUPPORTFILESDIR=share/mysql"
+      "-DINSTALL_MYSQLSHAREDIR=share/mysql"
+      "-DINSTALL_MYSQLTESTDIR="
+      "-DINSTALL_DOCDIR=share/mysql/docs"
+      "-DINSTALL_SHAREDIR=share/mysql"
+    ];
+
+    postInstall = ''
+      moveToOutput "lib/*.a" $static
+      so=${stdenv.hostPlatform.extensions.sharedLibrary}
+      ln -s libmysqlclient$so $out/lib/libmysqlclient_r$so
+    '';
+
+    passthru = {
+      mysqlVersion = lib.versions.majorMinor finalAttrs.version;
+      tests.mysql =
+        nixosTests.mysql."mysql${lib.versions.major finalAttrs.version}${lib.versions.minor finalAttrs.version}";
+    };
+
+    meta = {
+      homepage = "https://www.mysql.com/";
+      description = "World's most popular open source database";
+      license = lib.licenses.gpl2;
+      maintainers = with lib.maintainers; [ _81reap ];
+      platforms = lib.platforms.unix;
+    };
+  };
+  client = stdenv.mkDerivation (
+    finalAttrs:
+    let
+      common' = common finalAttrs;
+    in
+    common'
+    // {
+      pname = "mysql-client";
+
+      cmakeFlags = common'.cmakeFlags ++ [
+        "-DWITHOUT_SERVER=ON"
+        "-DINSTALL_MYSQLSHAREDIR=share/mysql-client"
+      ];
+      meta = common'.meta // {
+        mainProgram = "mysql";
+      };
+    }
+  );
+in
+
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    common' = common finalAttrs;
+  in
+  common'
+  // {
+    pname = "mysql";
+
+    meta = common'.meta // {
+      mainProgram = "mysqld";
+    };
+
+    passthru = lib.recursiveUpdate common'.passthru {
+      inherit client;
+      connector-c = client;
+      server = finalAttrs.finalPackage;
+      tests.mysql-secure-root-by-default =
+        nixosTests.mysql-secure-root.secure-by-default."mysql${lib.versions.major finalAttrs.version}${lib.versions.minor finalAttrs.version}";
+      tests.mysql-root-can-be-kept-insecure =
+        nixosTests.mysql-secure-root.can-be-insecure."mysql${lib.versions.major finalAttrs.version}${lib.versions.minor finalAttrs.version}";
+    };
+  }
+)
