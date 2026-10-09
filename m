From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] percona-xtrabackup: fix build with GCC16
Date: Fri, 09 Oct 2026 12:43:30 +0000
Message-ID: <572111.patch.cc00a1bda29e@nixpkgs.nixlore.dev>
In-Reply-To: <572111@nixpkgs.nixlore.dev>
References: <572111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572111/commits/cc00a1bda29eb9362013db9979e0afdbfba8af22
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also unbundle more libraries
---
 pkgs/tools/backup/percona-xtrabackup/8_4.nix     | 14 +++++++++++++-
 pkgs/tools/backup/percona-xtrabackup/generic.nix |  7 ++++++-
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/percona-xtrabackup/8_4.nix b/pkgs/tools/backup/percona-xtrabackup/8_4.nix
index 82bca0696e61..0dd31d06635c 100644
--- a/pkgs/tools/backup/percona-xtrabackup/8_4.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/8_4.nix
@@ -1,4 +1,4 @@
-{ callPackage, ... }@args:
+{ callPackage, fetchpatch, ... }@args:
 
 callPackage ./generic.nix (
   args
@@ -10,6 +10,18 @@ callPackage ./generic.nix (
     fetchSubmodules = true;
 
     extraPatches = [
+      # Fix build with GCC16
+      (fetchpatch {
+        url = "https://github.com/percona/percona-xtrabackup/commit/024437d597e92c950faa4efa59429ee2e801dd58.patch";
+        hash = "sha256-BRVDDgaiekCJ5OMdzh5O1FIOn+ACor2HilK3gt3Jw94=";
+        excludes = [
+          "router/src/mysql_rest_service/src/mrs/authentication/helper/scram.h"
+        ];
+      })
+      (fetchpatch {
+        url = "https://github.com/percona/percona-xtrabackup/commit/c03c65750311b84167652a211b8f7ac50b68de9b.patch";
+        hash = "sha256-MIMY5BavSYpiCXiSVT4PoVpCgf30ve17Z2oXLGs1d8Y=";
+      })
     ];
 
     extraPostInstall = "";
diff --git a/pkgs/tools/backup/percona-xtrabackup/generic.nix b/pkgs/tools/backup/percona-xtrabackup/generic.nix
index eb64e217a550..89b729af007e 100644
--- a/pkgs/tools/backup/percona-xtrabackup/generic.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/generic.nix
@@ -16,6 +16,7 @@
   libgcrypt,
   libgpg-error,
   lz4,
+  icu,
   ncurses,
   numactl,
   openssl,
@@ -24,6 +25,7 @@
   valgrind,
   xxd,
   zlib,
+  zstd,
   perlPackages,
   version,
   hash,
@@ -32,7 +34,6 @@
   extraPostInstall ? "",
   ...
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "percona-xtrabackup";
   inherit version;
@@ -62,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgcrypt
     libgpg-error
     lz4
+    icu
     ncurses
     numactl
     openssl
@@ -70,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     valgrind
     xxd
     zlib
+    zstd
   ]
   ++ (with perlPackages; [
     perl
@@ -86,12 +89,14 @@ stdenv.mkDerivation (finalAttrs: {
     "-DWITH_BOOST=system"
     "-DWITH_CURL=system"
     "-DWITH_EDITLINE=system"
+    "-DWITH_ICU=system"
     "-DWITH_LIBEVENT=system"
     "-DWITH_LZ4=system"
     "-DWITH_PROTOBUF=system"
     "-DWITH_SASL=system"
     "-DWITH_SSL=system"
     "-DWITH_ZLIB=system"
+    "-DWITH_ZSTD=system"
     "-DWITH_VALGRIND=ON"
     "-DWITH_MAN_PAGES=OFF"
   ];
