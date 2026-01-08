From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/30] mariadb-connector-c: add MySQL library aliases for MinGW
Date: Thu, 08 Jan 2026 16:06:52 +0000
Message-ID: <478115.patch.2591f0ca0b14@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/2591f0ca0b14f462c72ae691ad19c4f82c3f22e0
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add MySQL-compatible symlinks for Qt6 FindMySQL.cmake
- libmysqlclient.dll.a -> liblibmariadb.dll.a
- libmysqlclient_r.dll.a -> liblibmariadb.dll.a
- libmysqlclient.a -> libmariadbclient.a
- libmysqlclient_r.a -> libmariadbclient.a
- Needed for Qt6 MySQL plugin on MinGW
Refs: MSYS2 mingw-w64-mariadb-connector-c.
---
 .../sql/mariadb/connector-c/default.nix       | 74 ++++++++++++++++++-
 1 file changed, 72 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
index 7d7d2c7b3eaf..11c71fe2d305 100644
--- a/pkgs/servers/sql/mariadb/connector-c/default.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/default.nix
@@ -53,7 +53,27 @@ stdenv.mkDerivation {
     "-DMARIADB_UNIX_ADDR=/run/mysqld/mysqld.sock"
     "-DWITH_CURL=ON"
     "-DWITH_EXTERNAL_ZLIB=ON"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [
     "-DWITH_MYSQLCOMPAT=ON"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    # MSYS2 mingw-w64-libmariadbclient builds these plugins STATIC to avoid relocation issues
+    # and to keep the build working with MinGW toolchains.
+    "-DWITH_MYSQLCOMPAT=OFF"
+    "-DWITH_SSL=SCHANNEL"
+    "-DWITH_UNIT_TESTS=OFF"
+    "-DCLIENT_PLUGIN_AUTH_GSSAPI_CLIENT=STATIC"
+    "-DCLIENT_PLUGIN_DIALOG=STATIC"
+    "-DCLIENT_PLUGIN_REMOTE_IO=STATIC"
+    "-DCLIENT_PLUGIN_PVIO_NPIPE=STATIC"
+    "-DCLIENT_PLUGIN_PVIO_SHMEM=STATIC"
+    "-DCLIENT_PLUGIN_CLIENT_ED25519=STATIC"
+    "-DCLIENT_PLUGIN_CACHING_SHA2_PASSWORD=STATIC"
+    "-DCLIENT_PLUGIN_SHA256_PASSWORD=STATIC"
+    "-DCLIENT_PLUGIN_MYSQL_CLEAR_PASSWORD=STATIC"
+    "-DCLIENT_PLUGIN_MYSQL_OLD_PASSWORD=STATIC"
+    "-DCLIENT_PLUGIN_ZSTD=STATIC"
   ];
 
   postPatch = ''
@@ -64,6 +84,11 @@ stdenv.mkDerivation {
       --replace-fail '#define PLUGIN_DIR "%s/@INSTALL_PLUGINDIR@"' "#define PLUGIN_DIR \"$out/lib/mariadb/plugin\"" \
       --replace-fail '#define PKG_PLUGINDIR "%s/@INSTALL_PLUGINDIR@"' "#define PKG_PLUGINDIR \"$out/lib/mariadb/plugin\""
   ''
+  + lib.optionalString stdenv.hostPlatform.isMinGW ''
+    # MinGW: strerror_r is not available; use strerror_s instead.
+    substituteInPlace libmariadb/ma_net.c \
+      --replace-fail "strerror_r(save_errno, errmsg, 100);" "strerror_s(errmsg, 100, save_errno);"
+  ''
   + lib.optionalString stdenv.hostPlatform.isStatic ''
     # Disables all dynamic plugins
     substituteInPlace cmake/plugins.cmake \
@@ -88,16 +113,61 @@ stdenv.mkDerivation {
   buildInputs = [ libiconv ];
 
   postInstall = ''
-    moveToOutput bin/mariadb_config "$dev"
+    moveToOutput "bin/mariadb_config${stdenv.hostPlatform.extensions.executable}" "$dev"
   '';
 
   postFixup = ''
-    ln -sv mariadb_config $dev/bin/mysql_config
+    mkdir -p $dev/bin
+    ln -sv "mariadb_config${stdenv.hostPlatform.extensions.executable}" "$dev/bin/mysql_config${stdenv.hostPlatform.extensions.executable}"
     ln -sv mariadb $out/lib/mysql
     ln -sv mariadb $dev/include/mysql
     ln -sv mariadb_version.h $dev/include/mariadb/mysql_version.h
     ln -sv libmariadb.pc $dev/lib/pkgconfig/mysqlclient.pc
     install -Dm644 include/ma_config.h $dev/include/mariadb/my_config.h
+  ''
+  + lib.optionalString stdenv.hostPlatform.isMinGW ''
+    # Qt's FindMySQL.cmake looks for MySQL client libraries by conventional names
+    # (e.g. libmysqlclient.dll.a / libmysqlclient_r.dll.a). MSYS2 provides these by
+    # copying/aliasing MariaDB connector libs; do the same so cross-configuration can
+    # find MySQL_LIBRARY.
+    if [ -d "$out/lib/mariadb" ]; then
+      imp_src=""
+      static_src=""
+
+      # Import library name differs across toolchains/buildsystems.
+      for cand in libmariadb.dll.a liblibmariadb.dll.a; do
+        if [ -e "$out/lib/mariadb/$cand" ]; then
+          imp_src="$cand"
+          break
+        fi
+      done
+
+      # Static client library name also varies.
+      for cand in libmariadbclient.a libmariadb.a; do
+        if [ -e "$out/lib/mariadb/$cand" ]; then
+          static_src="$cand"
+          break
+        fi
+      done
+
+      if [ -n "$imp_src" ]; then
+        ln -sf "$imp_src" "$out/lib/mariadb/libmysqlclient.dll.a"
+        ln -sf "$imp_src" "$out/lib/mariadb/libmysqlclient_r.dll.a"
+        # Also provide top-level libdir aliases so CMake's find_library() can locate them
+        # without knowing about the /lib/mariadb subdirectory.
+        mkdir -p "$out/lib"
+        ln -sf "mariadb/libmysqlclient.dll.a" "$out/lib/libmysqlclient.dll.a"
+        ln -sf "mariadb/libmysqlclient_r.dll.a" "$out/lib/libmysqlclient_r.dll.a"
+      fi
+
+      if [ -n "$static_src" ]; then
+        ln -sf "$static_src" "$out/lib/mariadb/libmysqlclient.a"
+        ln -sf "$static_src" "$out/lib/mariadb/libmysqlclient_r.a"
+        mkdir -p "$out/lib"
+        ln -sf "mariadb/libmysqlclient.a" "$out/lib/libmysqlclient.a"
+        ln -sf "mariadb/libmysqlclient_r.a" "$out/lib/libmysqlclient_r.a"
+      fi
+    fi
   '';
 
   meta = {
