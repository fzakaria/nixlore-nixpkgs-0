From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] percona-server: provide separate client package
Date: Wed, 24 Jun 2026 21:00:17 +0000
Message-ID: <535075.patch.832827f40a9b@nixpkgs.nixlore.dev>
In-Reply-To: <535075@nixpkgs.nixlore.dev>
References: <535075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535075/commits/832827f40a9b95fa8e8103f0503eba0eb3b132a3
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adopts the packaging pattern already used by mariadb to build a
smaller package containing only the mysql client executables.

Downside: This makes overridability of e.g. version a bit worse, as we
are loosing the finalAttrs overridability machinery in `common`.
---
 pkgs/servers/sql/percona-server/8_4.nix | 396 ++++++++++++++----------
 1 file changed, 224 insertions(+), 172 deletions(-)

diff --git a/pkgs/servers/sql/percona-server/8_4.nix b/pkgs/servers/sql/percona-server/8_4.nix
index 694ac890215c..50b6d2377dd3 100644
--- a/pkgs/servers/sql/percona-server/8_4.nix
+++ b/pkgs/servers/sql/percona-server/8_4.nix
@@ -48,181 +48,233 @@
 
 assert !(withJemalloc && withTcmalloc);
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "percona-server";
-  version = "8.4.10-10";
+let
+  # baseline, used for building both client and server
+  common = finalAttrs: {
+    version = "8.4.10-10";
 
-  src = fetchurl {
-    url = "https://downloads.percona.com/downloads/Percona-Server-${lib.versions.majorMinor finalAttrs.version}/Percona-Server-${finalAttrs.version}/source/tarball/percona-server-${finalAttrs.version}.tar.gz";
-    hash = "sha256-IjHeflYc3AMd6hNXDEYegXm14wjyt9hX3gIVtOQzauU=";
-  };
-
-  nativeBuildInputs = [
-    bison
-    cmake
-    pkg-config
-    makeWrapper
-    # required for scripts/CMakeLists.txt
-    coreutils
-    gnugrep
-    procps
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
-
-  patches = [
-    ./no-force-outline-atomics.patch # Do not force compilers to turn on -moutline-atomics switch
-    ./coredumper-explicitly-import-unistd.patch # fix build on aarch64-linux
-  ];
-
-  ## NOTE: MySQL upstream frequently twiddles the invocations of libtool. When updating, you might proactively grep for libtool references.
-  postPatch = ''
-    substituteInPlace cmake/libutils.cmake --replace /usr/bin/libtool libtool
-    substituteInPlace cmake/os/Darwin.cmake --replace /usr/bin/libtool libtool
-    # The rocksdb setup script is called with `env -i` and cannot find anything in PATH.
-    patchShebangs storage/rocksdb/get_rocksdb_files.sh
-    substituteInPlace storage/rocksdb/get_rocksdb_files.sh --replace mktemp ${coreutils}/bin/mktemp
-    substituteInPlace storage/rocksdb/get_rocksdb_files.sh --replace "rm $MKFILE" "${coreutils}/bin/rm $MKFILE"
-    substituteInPlace storage/rocksdb/get_rocksdb_files.sh --replace "make --" "${gnumake}/bin/make --"
-  '';
-
-  buildInputs = [
-    boost
-    (curl.override { inherit openssl; })
-    icu
-    libedit
-    libevent
-    lz4
-    ncurses
-    openssl
-    protobuf
-    re2
-    readline
-    zlib
-    zstd
-    libfido2
-    openldap
-    perl
-    cyrus_sasl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    numactl
-    libtirpc
-    systemd
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cctools
-    developer_cmds
-    DarwinTools
-  ]
-  ++ lib.optional (stdenv.hostPlatform.isLinux && withJemalloc) jemalloc
-  ++ lib.optional (stdenv.hostPlatform.isLinux && withTcmalloc) gperftools;
-
-  outputs = [
-    "out"
-    "static"
-  ];
-
-  cmakeFlags = [
-    # Percona-specific flags.
-    "-DPORTABLE=1"
-    "-DWITH_LDAP=system"
-    "-DROCKSDB_DISABLE_AVX2=1"
-    "-DROCKSDB_DISABLE_MARCH_NATIVE=1"
-
-    # Flags taken from mysql package.
-    "-DFORCE_UNSUPPORTED_COMPILER=1" # To configure on Darwin.
-    "-DWITH_ROUTER=OFF" # It may be packaged separately.
-    "-DWITH_SYSTEM_LIBS=ON"
-    "-DWITH_UNIT_TESTS=OFF"
-    "-DMYSQL_UNIX_ADDR=/run/mysqld/mysqld.sock"
-    "-DMYSQL_DATADIR=/var/lib/mysql"
-    "-DINSTALL_INFODIR=share/mysql/docs"
-    "-DINSTALL_MANDIR=share/man"
-    "-DINSTALL_PLUGINDIR=lib/mysql/plugin"
-    "-DINSTALL_INCLUDEDIR=include/mysql"
-    "-DINSTALL_DOCREADMEDIR=share/mysql"
-    "-DINSTALL_SUPPORTFILESDIR=share/mysql"
-    "-DINSTALL_MYSQLSHAREDIR=share/mysql"
-    "-DINSTALL_MYSQLTESTDIR="
-    "-DINSTALL_DOCDIR=share/mysql/docs"
-    "-DINSTALL_SHAREDIR=share/mysql"
-
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "-DWITH_SYSTEMD=1"
-    "-DWITH_SYSTEMD_DEBUG=1"
-  ]
-  ++ lib.optional (stdenv.hostPlatform.isLinux && withJemalloc) "-DWITH_JEMALLOC=1"
-  ++ lib.optional (stdenv.hostPlatform.isLinux && withTcmalloc) "-DWITH_TCMALLOC=1";
-
-  postInstall = ''
-    moveToOutput "lib/*.a" $static
-    so=${stdenv.hostPlatform.extensions.sharedLibrary}
-    ln -s libperconaserverclient$so $out/lib/libmysqlclient_r$so
-
-    wrapProgram $out/bin/mysqld_safe --prefix PATH : ${
-      lib.makeBinPath [
-        coreutils
-        procps
-        gnugrep
-        gnused
-        hostname
-      ]
-    }
-    wrapProgram $out/bin/mysql_config --prefix PATH : ${
-      lib.makeBinPath [
-        coreutils
-        gnused
-      ]
-    }
-    wrapProgram $out/bin/ps_mysqld_helper --prefix PATH : ${
-      lib.makeBinPath [
-        coreutils
-        gnugrep
-      ]
-    }
-    wrapProgram $out/bin/ps-admin --prefix PATH : ${
-      lib.makeBinPath [
-        coreutils
-        gnugrep
-      ]
-    }
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    wrapProgram $out/bin/mysqld_multi --prefix PATH : ${
-      lib.makeBinPath [
-        coreutils
-        gnugrep
-      ]
-    }
-  '';
-
-  passthru = {
-    client = finalAttrs.finalPackage;
-    connector-c = finalAttrs.finalPackage;
-    server = finalAttrs.finalPackage;
-    mysqlVersion = lib.versions.majorMinor finalAttrs.version;
-    tests.percona-server =
-      nixosTests.mysql."percona-server_${lib.versions.major finalAttrs.version}_${lib.versions.minor finalAttrs.version}";
-    updateScript = gitUpdater {
-      url = "https://github.com/percona/percona-server";
-      rev-prefix = "Percona-Server-";
-      allowedVersions = "${lib.versions.major finalAttrs.version}\\.${lib.versions.minor finalAttrs.version}\\..+";
+    src = fetchurl {
+      url = "https://downloads.percona.com/downloads/Percona-Server-${lib.versions.majorMinor finalAttrs.version}/Percona-Server-${finalAttrs.version}/source/tarball/percona-server-${finalAttrs.version}.tar.gz";
+      hash = "sha256-IjHeflYc3AMd6hNXDEYegXm14wjyt9hX3gIVtOQzauU=";
     };
-  };
 
-  meta = {
-    homepage = "https://www.percona.com/software/mysql-database/percona-server";
-    description = ''
-      A free, fully compatible, enhanced, open source drop-in replacement for
-      MySQL® that provides superior performance, scalability and instrumentation.
-      Long-term support release.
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
     '';
-    license = lib.licenses.gpl2Only;
-    maintainers = [
-      lib.maintainers.leona
-      lib.maintainers.osnyx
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
+      developer_cmds
+      DarwinTools
+    ]
+    ++ lib.optional (stdenv.hostPlatform.isLinux && withJemalloc) jemalloc
+    ++ lib.optional (stdenv.hostPlatform.isLinux && withTcmalloc) gperftools;
+
+    outputs = [
+      "out"
+      "static"
+      "man"
     ];
-    platforms = lib.platforms.unix;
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
   };
-})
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
