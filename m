From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] percona-server: refactor files to allow for easier extensibility
Date: Mon, 16 Nov 2026 09:17:57 +0000
Message-ID: <588938.patch.2e74af30b694@nixpkgs.nixlore.dev>
In-Reply-To: <588938@nixpkgs.nixlore.dev>
References: <588938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588938/commits/2e74af30b694a4fd330b5df849f9db8ab3fe77f7
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/percona-server/8_4.nix     | 280 -------------------
 pkgs/servers/sql/percona-server/common.nix  | 283 ++++++++++++++++++++
 pkgs/servers/sql/percona-server/default.nix |  11 +-
 3 files changed, 288 insertions(+), 286 deletions(-)
 delete mode 100644 pkgs/servers/sql/percona-server/8_4.nix
 create mode 100644 pkgs/servers/sql/percona-server/common.nix

diff --git a/pkgs/servers/sql/percona-server/8_4.nix b/pkgs/servers/sql/percona-server/8_4.nix
deleted file mode 100644
index 838853f1cc4e..000000000000
--- a/pkgs/servers/sql/percona-server/8_4.nix
+++ /dev/null
@@ -1,280 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gitUpdater,
-  bison,
-  cmake,
-  pkg-config,
-  boost,
-  icu,
-  libedit,
-  libevent,
-  lz4,
-  ncurses,
-  openssl,
-  perl,
-  protobuf,
-  re2,
-  readline,
-  zlib,
-  zstd,
-  libfido2,
-  numactl,
-  cctools,
-  developer_cmds,
-  libtirpc,
-  rpcsvc-proto,
-  curl,
-  DarwinTools,
-  nixosTests,
-  coreutils,
-  procps,
-  gnused,
-  gnugrep,
-  hostname,
-  makeWrapper,
-  systemd,
-  # Percona-specific deps
-  cyrus_sasl,
-  gnumake,
-  openldap,
-  # optional: different malloc implementations
-  withJemalloc ? false,
-  withTcmalloc ? false,
-  jemalloc,
-  gperftools,
-}:
-
-assert !(withJemalloc && withTcmalloc);
-
-let
-  # baseline, used for building both client and server
-  common = finalAttrs: {
-    version = "8.4.11-11";
-
-    src = fetchurl {
-      url = "https://downloads.percona.com/downloads/Percona-Server-${lib.versions.majorMinor finalAttrs.version}/Percona-Server-${finalAttrs.version}/source/tarball/percona-server-${finalAttrs.version}.tar.gz";
-      hash = "sha256-L7kOI1wlGD1zyXLLpIGjLqLZDO/KBmn+B4be/CrN+hg=";
-    };
-
-    nativeBuildInputs = [
-      bison
-      cmake
-      pkg-config
-      makeWrapper
-      # required for scripts/CMakeLists.txt
-      coreutils
-      gnugrep
-      procps
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
-
-    patches = [
-      ./no-force-outline-atomics.patch # Do not force compilers to turn on -moutline-atomics switch
-      ./coredumper-explicitly-import-unistd.patch # fix build on aarch64-linux
-    ];
-
-    ## NOTE: MySQL upstream frequently twiddles the invocations of libtool. When updating, you might proactively grep for libtool references.
-    postPatch = ''
-      substituteInPlace cmake/libutils.cmake --replace /usr/bin/libtool libtool
-      substituteInPlace cmake/os/Darwin.cmake --replace /usr/bin/libtool libtool
-      # The rocksdb setup script is called with `env -i` and cannot find anything in PATH.
-      patchShebangs storage/rocksdb/get_rocksdb_files.sh
-      substituteInPlace storage/rocksdb/get_rocksdb_files.sh --replace mktemp ${coreutils}/bin/mktemp
-      substituteInPlace storage/rocksdb/get_rocksdb_files.sh --replace "rm $MKFILE" "${coreutils}/bin/rm $MKFILE"
-      substituteInPlace storage/rocksdb/get_rocksdb_files.sh --replace "make --" "${gnumake}/bin/make --"
-    '';
-
-    buildInputs = [
-      boost
-      (curl.override { inherit openssl; })
-      icu
-      libedit
-      libevent
-      lz4
-      ncurses
-      openssl
-      protobuf
-      re2
-      readline
-      zlib
-      zstd
-      libfido2
-      openldap
-      perl
-      cyrus_sasl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      numactl
-      libtirpc
-      systemd
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      cctools
-      developer_cmds
-      DarwinTools
-    ]
-    ++ lib.optional (stdenv.hostPlatform.isLinux && withJemalloc) jemalloc
-    ++ lib.optional (stdenv.hostPlatform.isLinux && withTcmalloc) gperftools;
-
-    outputs = [
-      "out"
-      "static"
-      "man"
-    ];
-
-    cmakeFlags = [
-      # Percona-specific flags.
-      "-DPORTABLE=1"
-      "-DWITH_LDAP=system"
-      "-DROCKSDB_DISABLE_AVX2=1"
-      "-DROCKSDB_DISABLE_MARCH_NATIVE=1"
-
-      # Flags taken from mysql package.
-      "-DFORCE_UNSUPPORTED_COMPILER=1" # To configure on Darwin.
-      "-DWITH_ROUTER=OFF" # It may be packaged separately.
-      "-DWITH_SYSTEM_LIBS=ON"
-      "-DWITH_UNIT_TESTS=OFF"
-      "-DMYSQL_UNIX_ADDR=/run/mysqld/mysqld.sock"
-      "-DMYSQL_DATADIR=/var/lib/mysql"
-      "-DINSTALL_INFODIR=share/mysql/docs"
-      "-DINSTALL_MANDIR=share/man"
-      "-DINSTALL_PLUGINDIR=lib/mysql/plugin"
-      "-DINSTALL_INCLUDEDIR=include/mysql"
-      "-DINSTALL_DOCREADMEDIR=share/mysql"
-      "-DINSTALL_SUPPORTFILESDIR=share/mysql"
-      "-DINSTALL_MYSQLSHAREDIR=share/mysql"
-      "-DINSTALL_MYSQLTESTDIR="
-      "-DINSTALL_DOCDIR=share/mysql/docs"
-      "-DINSTALL_SHAREDIR=share/mysql"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      "-DWITH_SYSTEMD=1"
-      "-DWITH_SYSTEMD_DEBUG=1"
-    ]
-    ++ lib.optional (stdenv.hostPlatform.isLinux && withJemalloc) "-DWITH_JEMALLOC=1"
-    ++ lib.optional (stdenv.hostPlatform.isLinux && withTcmalloc) "-DWITH_TCMALLOC=1";
-
-    postInstall = ''
-      moveToOutput "lib/*.a" $static
-      so=${stdenv.hostPlatform.extensions.sharedLibrary}
-      ln -s libperconaserverclient$so $out/lib/libmysqlclient_r$so
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      # support files are installed to an incorrect path `nix/store`<systemd-store-path>`,
-      # see cmake/systemd.cmake. These are: service units, tmpfiles rules
-      # But we do not need these anyways.
-      rm -r "$out"/nix/
-    '';
-
-    meta = {
-      homepage = "https://www.percona.com/software/mysql-database/percona-server";
-      description = ''
-        A free, fully compatible, enhanced, open source drop-in replacement for
-        MySQL® that provides superior performance, scalability and instrumentation.
-        Long-term support release.
-      '';
-      license = lib.licenses.gpl2Only;
-      maintainers = [
-        lib.maintainers.leona
-        lib.maintainers.osnyx
-      ];
-      platforms = lib.platforms.unix;
-    };
-
-    passthru = {
-      mysqlVersion = lib.versions.majorMinor finalAttrs.version;
-    };
-
-  };
-  client = stdenv.mkDerivation (
-    finalAttrs:
-    let
-      common' = common finalAttrs;
-    in
-    common'
-    // {
-      pname = "percona-client";
-      cmakeFlags = common'.cmakeFlags ++ [
-        "-DWITHOUT_SERVER=ON"
-        "-DINSTALL_MYSQLSHAREDIR=share/mysql-client"
-      ];
-
-      meta = common'.meta // {
-        mainProgram = "mysql";
-      };
-
-    }
-  );
-
-in
-stdenv.mkDerivation (
-  finalAttrs:
-  let
-    common' = common finalAttrs;
-  in
-  common'
-  // {
-    pname = "percona-server";
-
-    postInstall =
-      common'.postInstall
-      + ''
-
-        wrapProgram $out/bin/mysqld_safe --prefix PATH : ${
-          lib.makeBinPath [
-            coreutils
-            procps
-            gnugrep
-            gnused
-            hostname
-          ]
-        }
-        wrapProgram $out/bin/mysql_config --prefix PATH : ${
-          lib.makeBinPath [
-            coreutils
-            gnused
-          ]
-        }
-        wrapProgram $out/bin/ps_mysqld_helper --prefix PATH : ${
-          lib.makeBinPath [
-            coreutils
-            gnugrep
-          ]
-        }
-        wrapProgram $out/bin/ps-admin --prefix PATH : ${
-          lib.makeBinPath [
-            coreutils
-            gnugrep
-          ]
-        }
-      ''
-      + lib.optionalString stdenv.hostPlatform.isDarwin ''
-        wrapProgram $out/bin/mysqld_multi --prefix PATH : ${
-          lib.makeBinPath [
-            coreutils
-            gnugrep
-          ]
-        }
-      '';
-
-    meta = common'.meta // {
-      mainProgram = "mysqld";
-    };
-
-    passthru = {
-      inherit client;
-      connector-c = finalAttrs.finalPackage;
-      server = finalAttrs.finalPackage;
-      inherit (common'.passthru) mysqlVersion;
-      tests.percona-server =
-        nixosTests.mysql."percona-server_${lib.versions.major finalAttrs.version}_${lib.versions.minor finalAttrs.version}";
-      updateScript = gitUpdater {
-        url = "https://github.com/percona/percona-server";
-        rev-prefix = "Percona-Server-";
-        allowedVersions = "${lib.versions.major finalAttrs.version}\\.${lib.versions.minor finalAttrs.version}\\..+";
-      };
-    };
-  }
-)
diff --git a/pkgs/servers/sql/percona-server/common.nix b/pkgs/servers/sql/percona-server/common.nix
new file mode 100644
index 000000000000..9cbc4023da26
--- /dev/null
+++ b/pkgs/servers/sql/percona-server/common.nix
@@ -0,0 +1,283 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gitUpdater,
+  bison,
+  cmake,
+  pkg-config,
+  boost,
+  icu,
+  libedit,
+  libevent,
+  lz4,
+  ncurses,
+  openssl,
+  perl,
+  protobuf,
+  re2,
+  readline,
+  zlib,
+  zstd,
+  libfido2,
+  numactl,
+  cctools,
+  libtirpc,
+  rpcsvc-proto,
+  curl,
+  darwin,
+  nixosTests,
+  coreutils,
+  procps,
+  gnused,
+  gnugrep,
+  hostname,
+  makeWrapper,
+  systemd,
+  # Percona-specific deps
+  cyrus_sasl,
+  gnumake,
+  openldap,
+  # optional: different malloc implementations
+  withJemalloc ? false,
+  withTcmalloc ? false,
+  jemalloc,
+  gperftools,
+}:
+{
+  version,
+  hash,
+}:
+
+assert !(withJemalloc && withTcmalloc);
+
+let
+  # baseline, used for building both client and server
+  common = finalAttrs: {
+    inherit version;
+
+    src = fetchurl {
+      url = "https://downloads.percona.com/downloads/Percona-Server-${lib.versions.majorMinor finalAttrs.version}/Percona-Server-${finalAttrs.version}/source/tarball/percona-server-${finalAttrs.version}.tar.gz";
+      inherit hash;
+    };
+
+    nativeBuildInputs = [
+      bison
+      cmake
+      pkg-config
+      makeWrapper
+      # required for scripts/CMakeLists.txt
+      coreutils
+      gnugrep
+      procps
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
+
+    patches = [
+      ./no-force-outline-atomics.patch # Do not force compilers to turn on -moutline-atomics switch
+      ./coredumper-explicitly-import-unistd.patch # fix build on aarch64-linux
+    ];
+
+    ## NOTE: MySQL upstream frequently twiddles the invocations of libtool. When updating, you might proactively grep for libtool references.
+    postPatch = ''
+      substituteInPlace cmake/libutils.cmake --replace /usr/bin/libtool libtool
+      substituteInPlace cmake/os/Darwin.cmake --replace /usr/bin/libtool libtool
+      # The rocksdb setup script is called with `env -i` and cannot find anything in PATH.
+      patchShebangs storage/rocksdb/get_rocksdb_files.sh
+      substituteInPlace storage/rocksdb/get_rocksdb_files.sh --replace mktemp ${coreutils}/bin/mktemp
+      substituteInPlace storage/rocksdb/get_rocksdb_files.sh --replace "rm $MKFILE" "${coreutils}/bin/rm $MKFILE"
+      substituteInPlace storage/rocksdb/get_rocksdb_files.sh --replace "make --" "${gnumake}/bin/make --"
+    '';
+
+    buildInputs = [
+      boost
+      (curl.override { inherit openssl; })
+      icu
+      libedit
+      libevent
+      lz4
+      ncurses
+      openssl
+      protobuf
+      re2
+      readline
+      zlib
+      zstd
+      libfido2
+      openldap
+      perl
+      cyrus_sasl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      numactl
+      libtirpc
+      systemd
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cctools
+      darwin.developer_cmds
+      darwin.DarwinTools
+    ]
+    ++ lib.optional (stdenv.hostPlatform.isLinux && withJemalloc) jemalloc
+    ++ lib.optional (stdenv.hostPlatform.isLinux && withTcmalloc) gperftools;
+
+    outputs = [
+      "out"
+      "static"
+      "man"
+    ];
+
+    cmakeFlags = [
+      # Percona-specific flags.
+      "-DPORTABLE=1"
+      "-DWITH_LDAP=system"
+      "-DROCKSDB_DISABLE_AVX2=1"
+      "-DROCKSDB_DISABLE_MARCH_NATIVE=1"
+
+      # Flags taken from mysql package.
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
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      "-DWITH_SYSTEMD=1"
+      "-DWITH_SYSTEMD_DEBUG=1"
+    ]
+    ++ lib.optional (stdenv.hostPlatform.isLinux && withJemalloc) "-DWITH_JEMALLOC=1"
+    ++ lib.optional (stdenv.hostPlatform.isLinux && withTcmalloc) "-DWITH_TCMALLOC=1";
+
+    postInstall = ''
+      moveToOutput "lib/*.a" $static
+      so=${stdenv.hostPlatform.extensions.sharedLibrary}
+      ln -s libperconaserverclient$so $out/lib/libmysqlclient_r$so
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      # support files are installed to an incorrect path `nix/store`<systemd-store-path>`,
+      # see cmake/systemd.cmake. These are: service units, tmpfiles rules
+      # But we do not need these anyways.
+      rm -r "$out"/nix/
+    '';
+
+    meta = {
+      homepage = "https://www.percona.com/software/mysql-database/percona-server";
+      description = ''
+        A free, fully compatible, enhanced, open source drop-in replacement for
+        MySQL® that provides superior performance, scalability and instrumentation.
+        Long-term support release.
+      '';
+      license = lib.licenses.gpl2Only;
+      maintainers = [
+        lib.maintainers.leona
+        lib.maintainers.osnyx
+      ];
+      platforms = lib.platforms.unix;
+    };
+
+    passthru = {
+      mysqlVersion = lib.versions.majorMinor finalAttrs.version;
+    };
+
+  };
+  client = stdenv.mkDerivation (
+    finalAttrs:
+    let
+      common' = common finalAttrs;
+    in
+    common'
+    // {
+      pname = "percona-client";
+      cmakeFlags = common'.cmakeFlags ++ [
+        "-DWITHOUT_SERVER=ON"
+        "-DINSTALL_MYSQLSHAREDIR=share/mysql-client"
+      ];
+
+      meta = common'.meta // {
+        mainProgram = "mysql";
+      };
+
+    }
+  );
+
+in
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    common' = common finalAttrs;
+  in
+  common'
+  // {
+    pname = "percona-server";
+
+    postInstall =
+      common'.postInstall
+      + ''
+
+        wrapProgram $out/bin/mysqld_safe --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            procps
+            gnugrep
+            gnused
+            hostname
+          ]
+        }
+        wrapProgram $out/bin/mysql_config --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            gnused
+          ]
+        }
+        wrapProgram $out/bin/ps_mysqld_helper --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            gnugrep
+          ]
+        }
+        wrapProgram $out/bin/ps-admin --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            gnugrep
+          ]
+        }
+      ''
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        wrapProgram $out/bin/mysqld_multi --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            gnugrep
+          ]
+        }
+      '';
+
+    meta = common'.meta // {
+      mainProgram = "mysqld";
+    };
+
+    passthru = {
+      inherit client;
+      connector-c = finalAttrs.finalPackage;
+      server = finalAttrs.finalPackage;
+      inherit (common'.passthru) mysqlVersion;
+      tests.percona-server =
+        nixosTests.mysql."percona-server_${lib.versions.major finalAttrs.version}_${lib.versions.minor finalAttrs.version}";
+      updateScript = gitUpdater {
+        url = "https://github.com/percona/percona-server";
+        rev-prefix = "Percona-Server-";
+        allowedVersions = "${lib.versions.major finalAttrs.version}\\.${lib.versions.minor finalAttrs.version}\\..+";
+      };
+    };
+  }
+)
diff --git a/pkgs/servers/sql/percona-server/default.nix b/pkgs/servers/sql/percona-server/default.nix
index 4c97cbc977cc..1135e5f08389 100644
--- a/pkgs/servers/sql/percona-server/default.nix
+++ b/pkgs/servers/sql/percona-server/default.nix
@@ -1,8 +1,7 @@
-pkgs: {
-  percona-server_8_4 = pkgs.callPackage ./8_4.nix {
-    inherit (pkgs.darwin) developer_cmds DarwinTools;
-    # newer versions cause linking failures against `libabsl_spinlock_wait`
-    protobuf = pkgs.protobuf_21;
+self: {
+  percona-server_8_4 = self.callPackage ./common.nix { } {
+    version = "8.4.11-11";
+    hash = "sha256-L7kOI1wlGD1zyXLLpIGjLqLZDO/KBmn+B4be/CrN+hg=";
   };
-  percona-server = pkgs.percona-server_8_4;
+  percona-server = self.percona-server_8_4;
 }
