From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mysql-shell_8: use system packages for building
Date: Mon, 20 Jul 2026 07:36:23 +0000
Message-ID: <543743.patch.29d8a8e1da0b@nixpkgs.nixlore.dev>
In-Reply-To: <543743@nixpkgs.nixlore.dev>
References: <543743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543743/commits/29d8a8e1da0b605d5cd567889383d2b6b26b01e4
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use explicit -DWITH_XXX=system flags instead of -DWITH_SYSTEM_LIBS=ON
- Add -DWITH_SSL=system and -DWITH_CURL=system for shell cmake
- Remove unnecessary dependencies: readline, libevent, re2, ncurses, libfido2, cyrus_sasl, openldap
---
 pkgs/development/tools/mysql-shell/8.nix | 31 ++++++++++++------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/mysql-shell/8.nix b/pkgs/development/tools/mysql-shell/8.nix
index 238742bd3ebf..0f4cf48f82b2 100644
--- a/pkgs/development/tools/mysql-shell/8.nix
+++ b/pkgs/development/tools/mysql-shell/8.nix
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
@@ -124,8 +110,19 @@ stdenv.mkDerivation (finalAttrs: {
     # Build MySQL
     echo "Building mysqlclient mysqlxclient"
 
-    cmake -DWITH_SYSTEM_LIBS=ON -DWITH_FIDO=system -DWITH_ROUTER=OFF -DWITH_UNIT_TESTS=OFF \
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
+      -DWITH_ROUTER=OFF \
+      -DWITH_UNIT_TESTS=OFF \
+      -DFORCE_UNSUPPORTED_COMPILER=1 \
+      -S ../mysql -B ../mysql/build
 
     cmake --build ../mysql/build --parallel ''${NIX_BUILD_CORES:-1} --target mysqlclient mysqlxclient
 
@@ -137,6 +134,8 @@ stdenv.mkDerivation (finalAttrs: {
       "-DWITH_LZ4=system"
       "-DWITH_ZLIB=system"
       "-DWITH_PROTOBUF=system"
+      "-DWITH_SSL=system"
+      "-DWITH_CURL=system"
       "-DHAVE_PYTHON=1"
     )
   '';
