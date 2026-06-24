From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] mysql84: provide separate client package
Date: Wed, 24 Jun 2026 21:00:20 +0000
Message-ID: <535075.patch.f3fa5322e103@nixpkgs.nixlore.dev>
In-Reply-To: <535075@nixpkgs.nixlore.dev>
References: <535075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535075/commits/f3fa5322e10351cfa65c4547dfd75d13982c284d
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysql84/package.nix | 220 ++++++++++++++++------------
 1 file changed, 128 insertions(+), 92 deletions(-)

diff --git a/pkgs/by-name/my/mysql84/package.nix b/pkgs/by-name/my/mysql84/package.nix
index a5cb49301a7b..9403fcd2ace9 100644
--- a/pkgs/by-name/my/mysql84/package.nix
+++ b/pkgs/by-name/my/mysql84/package.nix
@@ -26,108 +26,144 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mysql";
-  version = "8.4.11";
+let
+  common = finalAttrs: {
 
-  src = fetchurl {
-    url = "https://dev.mysql.com/get/Downloads/MySQL-${lib.versions.majorMinor finalAttrs.version}/mysql-${finalAttrs.version}.tar.gz";
-    hash = "sha256-6zBRFk1iXdNGqCA/duDV1dmuxR2+nVF4jjnsaz8TlMI=";
-  };
+    version = "8.4.11";
 
-  nativeBuildInputs = [
-    bison
-    cmake
-    pkg-config
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
+    src = fetchurl {
+      url = "https://dev.mysql.com/get/Downloads/MySQL-${lib.versions.majorMinor finalAttrs.version}/mysql-${finalAttrs.version}.tar.gz";
+      hash = "sha256-6zBRFk1iXdNGqCA/duDV1dmuxR2+nVF4jjnsaz8TlMI=";
+    };
 
-  patches = [
-    ./no-force-outline-atomics.patch # Do not force compilers to turn on -moutline-atomics switch
-  ];
+    patches = [
+      ./no-force-outline-atomics.patch # Do not force compilers to turn on -moutline-atomics switch
+    ];
 
-  ## NOTE: MySQL upstream frequently twiddles the invocations of libtool. When updating, you might proactively grep for libtool references.
-  postPatch = ''
-    substituteInPlace cmake/libutils.cmake --replace /usr/bin/libtool libtool
-    substituteInPlace cmake/os/Darwin.cmake --replace /usr/bin/libtool libtool
-  '';
+    ## NOTE: MySQL upstream frequently twiddles the invocations of libtool. When updating, you might proactively grep for libtool references.
+    postPatch = ''
+      substituteInPlace cmake/libutils.cmake --replace /usr/bin/libtool libtool
+      substituteInPlace cmake/os/Darwin.cmake --replace /usr/bin/libtool libtool
+    '';
+    nativeBuildInputs = [
+      bison
+      cmake
+      pkg-config
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
 
-  buildInputs = [
-    (curl.override { inherit openssl; })
-    icu
-    libedit
-    libevent
-    lz4
-    ncurses
-    openssl
-    protobuf_21
-    re2
-    readline
-    zlib
-    zstd
-    libfido2
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    numactl
-    libtirpc
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cctools
-    darwin.developer_cmds
-    darwin.DarwinTools
-  ];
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
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cctools
+      darwin.developer_cmds
+      darwin.DarwinTools
+    ];
 
-  outputs = [
-    "out"
-    "static"
-  ];
+    outputs = [
+      "out"
+      "static"
+      "man"
+    ];
 
-  cmakeFlags = [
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
-  ];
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
 
-  postInstall = ''
-    moveToOutput "lib/*.a" $static
-    so=${stdenv.hostPlatform.extensions.sharedLibrary}
-    ln -s libmysqlclient$so $out/lib/libmysqlclient_r$so
-  '';
+    postInstall = ''
+      moveToOutput "lib/*.a" $static
+      so=${stdenv.hostPlatform.extensions.sharedLibrary}
+      ln -s libmysqlclient$so $out/lib/libmysqlclient_r$so
+    '';
 
-  passthru = {
-    client = finalAttrs.finalPackage;
-    connector-c = finalAttrs.finalPackage;
-    server = finalAttrs.finalPackage;
-    mysqlVersion = lib.versions.majorMinor finalAttrs.version;
-    tests = {
-      mysql =
+    passthru = {
+      mysqlVersion = lib.versions.majorMinor finalAttrs.version;
+      tests.mysql =
         nixosTests.mysql."mysql${lib.versions.major finalAttrs.version}${lib.versions.minor finalAttrs.version}";
-      mysql-secure-root-by-default =
-        nixosTests.mysql-secure-root.secure-by-default."mysql${lib.versions.major finalAttrs.version}${lib.versions.minor finalAttrs.version}";
-      mysql-root-can-be-kept-insecure =
-        nixosTests.mysql-secure-root.can-be-insecure."mysql${lib.versions.major finalAttrs.version}${lib.versions.minor finalAttrs.version}";
     };
-  };
 
-  meta = {
-    homepage = "https://www.mysql.com/";
-    description = "World's most popular open source database";
-    license = lib.licenses.gpl2;
-    maintainers = [
-    ];
-    platforms = lib.platforms.unix;
+    meta = {
+      homepage = "https://www.mysql.com/";
+      description = "World's most popular open source database";
+      license = lib.licenses.gpl2;
+      maintainers = [
+      ];
+      platforms = lib.platforms.unix;
+    };
   };
-})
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
