From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mysql-shell_9: use system packages for building
Date: Mon, 20 Jul 2026 07:36:22 +0000
Message-ID: <543743.patch.b99fef8fd580@nixpkgs.nixlore.dev>
In-Reply-To: <543743@nixpkgs.nixlore.dev>
References: <543743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543743/commits/b99fef8fd5803079927bf678b504b37b4c35145d
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use explicit -DWITH_XXX=system flags instead of -DWITH_SYSTEM_LIBS=ON
- Add -DWITH_SSL=system and -DWITH_CURL=system for shell cmake
- Change build target from mysqlrouter_all to routing_guidelines-objects
- Remove unnecessary dependencies: readline, libevent, re2, ncurses, libfido2, cyrus_sasl, openldap
---
 pkgs/development/tools/mysql-shell/9.nix | 33 ++++++++++++------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/tools/mysql-shell/9.nix b/pkgs/development/tools/mysql-shell/9.nix
index 14843a23f189..dc18a4499887 100644
--- a/pkgs/development/tools/mysql-shell/9.nix
+++ b/pkgs/development/tools/mysql-shell/9.nix
@@ -16,18 +16,11 @@
   libssh,
   zstd,
   lz4,
-  readline,
   libtirpc,
   rpcsvc-proto,
   libedit,
-  libevent,
   icu,
-  re2,
-  ncurses,
-  libfido2,
   python3,
-  cyrus_sasl,
-  openldap,
   antlr,
 }:
 
@@ -103,16 +96,9 @@ stdenv.mkDerivation (finalAttrs: {
     lz4
     openssl
     protobuf
-    readline
     zlib
     zstd
-    libevent
     icu
-    re2
-    ncurses
-    libfido2
-    cyrus_sasl
-    openldap
     python3
     antlr.runtime.cpp
   ]
@@ -128,11 +114,22 @@ stdenv.mkDerivation (finalAttrs: {
     # Build MySQL
     echo "Building mysqlclient mysqlxclient"
 
-    cmake -DWITH_SYSTEM_LIBS=ON -DWITH_FIDO=system -DWITH_ROUTER=ON -DWITH_UNIT_TESTS=OFF \
-      -DFORCE_UNSUPPORTED_COMPILER=1 -S ../mysql -B ../mysql/build
+    cmake \
+      -DWITH_SSL=system \
+      -DWITH_CURL=system \
+      -DWITH_LZ4=system \
+      -DWITH_ZSTD=system \
+      -DWITH_ZLIB=system \
+      -DWITH_ICU=system \
+      -DWITH_PROTOBUF=system \
+      -DWITH_EDITLINE=system \
+      -DWITH_ROUTER=ON \
+      -DWITH_UNIT_TESTS=OFF \
+      -DFORCE_UNSUPPORTED_COMPILER=1 \
+      -S ../mysql -B ../mysql/build
 
     cmake --build ../mysql/build --parallel ''${NIX_BUILD_CORES:-1} \
-      --target mysqlclient mysqlxclient mysqlbinlog mysql_binlog_event_standalone mysqlrouter_all
+      --target mysqlclient mysqlxclient mysqlbinlog mysql_binlog_event_standalone routing_guidelines-objects
 
     cmakeFlagsArray+=(
       "-DMYSQL_SOURCE_DIR=''${NIX_BUILD_TOP}/mysql"
@@ -142,6 +139,8 @@ stdenv.mkDerivation (finalAttrs: {
       "-DWITH_LZ4=system"
       "-DWITH_ZLIB=system"
       "-DWITH_PROTOBUF=system"
+      "-DWITH_SSL=system"
+      "-DWITH_CURL=system"
       "-DHAVE_PYTHON=1"
     )
   '';
