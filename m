From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-*: set guileImportsCheck
Date: Fri, 16 Oct 2026 20:44:33 +0000
Message-ID: <574978.patch.4f74cfdbb74a@nixpkgs.nixlore.dev>
In-Reply-To: <574978@nixpkgs.nixlore.dev>
References: <574978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574978/commits/4f74cfdbb74a5a60421b9bd5b143540aaf591964
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gu/guile-avahi/package.nix      | 2 ++
 pkgs/by-name/gu/guile-config/package.nix     | 2 ++
 pkgs/by-name/gu/guile-fibers/package.nix     | 2 ++
 pkgs/by-name/gu/guile-gnutls/package.nix     | 2 ++
 pkgs/by-name/gu/guile-goblins/package.nix    | 2 ++
 pkgs/by-name/gu/guile-lib/package.nix        | 2 ++
 pkgs/by-name/gu/guile-lsp-server/package.nix | 2 ++
 pkgs/by-name/gu/guile-lzlib/package.nix      | 2 ++
 pkgs/by-name/gu/guile-lzma/package.nix       | 2 ++
 pkgs/by-name/gu/guile-quickcheck/package.nix | 2 ++
 pkgs/by-name/gu/guile-semver/package.nix     | 2 ++
 pkgs/by-name/gu/guile-sjson/package.nix      | 2 ++
 pkgs/by-name/gu/guile-sqlite3/package.nix    | 2 ++
 pkgs/by-name/gu/guile-zlib/package.nix       | 2 ++
 pkgs/by-name/gu/guile-zstd/package.nix       | 2 ++
 15 files changed, 30 insertions(+)

diff --git a/pkgs/by-name/gu/guile-avahi/package.nix b/pkgs/by-name/gu/guile-avahi/package.nix
index 5636e28929fd..7f5e8a3b9da5 100644
--- a/pkgs/by-name/gu/guile-avahi/package.nix
+++ b/pkgs/by-name/gu/guile-avahi/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-unused-function";
 
+  guileImportsCheck = [ "avahi" ];
+
   meta = {
     description = "Bindings to Avahi for GNU Guile";
     homepage = "https://www.nongnu.org/guile-avahi/";
diff --git a/pkgs/by-name/gu/guile-config/package.nix b/pkgs/by-name/gu/guile-config/package.nix
index 05caeaa724c0..b01ef9ac550c 100644
--- a/pkgs/by-name/gu/guile-config/package.nix
+++ b/pkgs/by-name/gu/guile-config/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  guileImportsCheck = [ "config" ];
+
   meta = {
     description = "Configuration management library for GNU Guile";
     homepage = "https://gitlab.com/a-sassmannshausen/guile-config";
diff --git a/pkgs/by-name/gu/guile-fibers/package.nix b/pkgs/by-name/gu/guile-fibers/package.nix
index ce1052a4b7a6..c22838c5418c 100644
--- a/pkgs/by-name/gu/guile-fibers/package.nix
+++ b/pkgs/by-name/gu/guile-fibers/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     "GUILE_AUTO_COMPILE=0"
   ];
 
+  guileImportsCheck = [ "fibers" ];
+
   meta = {
     homepage = "https://codeberg.org/guile/fibers";
     description = "Concurrent ML-like concurrency for Guile";
diff --git a/pkgs/by-name/gu/guile-gnutls/package.nix b/pkgs/by-name/gu/guile-gnutls/package.nix
index a4a492ec8ab3..2ffd949aa77f 100644
--- a/pkgs/by-name/gu/guile-gnutls/package.nix
+++ b/pkgs/by-name/gu/guile-gnutls/package.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-guile-extension-dir=${placeholder "out"}/lib/guile/${guile.effectiveVersion}/extensions"
   ];
 
+  guileImportsCheck = [ "gnutls" ];
+
   meta = {
     homepage = "https://gitlab.com/gnutls/guile/";
     description = "Guile bindings for GnuTLS library";
diff --git a/pkgs/by-name/gu/guile-goblins/package.nix b/pkgs/by-name/gu/guile-goblins/package.nix
index e68ef771ce3d..c5edf4608197 100644
--- a/pkgs/by-name/gu/guile-goblins/package.nix
+++ b/pkgs/by-name/gu/guile-goblins/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   # tests hang on darwin, and fail randomly on aarch64-linux on ofborg
   doCheck = !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isAarch64;
 
+  guileImportsCheck = [ "goblins" ];
+
   meta = {
     description = "Spritely Goblins for Guile";
     homepage = "https://spritely.institute/goblins/";
diff --git a/pkgs/by-name/gu/guile-lib/package.nix b/pkgs/by-name/gu/guile-lib/package.nix
index 13bda1ec4999..6c11db9bf434 100644
--- a/pkgs/by-name/gu/guile-lib/package.nix
+++ b/pkgs/by-name/gu/guile-lib/package.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     "$(dirname $(echo ${lib.getLib stdenv.cc.cc}/lib*/libgcc_s.so))''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
   '';
 
+  guileImportsCheck = [ "htmlprag" ];
+
   meta = {
     homepage = "https://www.nongnu.org/guile-lib/";
     description = "Collection of useful Guile Scheme modules";
diff --git a/pkgs/by-name/gu/guile-lsp-server/package.nix b/pkgs/by-name/gu/guile-lsp-server/package.nix
index 08d03d1654fe..6414ee679ca5 100644
--- a/pkgs/by-name/gu/guile-lsp-server/package.nix
+++ b/pkgs/by-name/gu/guile-lsp-server/package.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
       --argv0 $out/bin/guile-lsp-server
   '';
 
+  guileImportsCheck = [ "lsp-server" ];
+
   meta = {
     homepage = "https://codeberg.org/rgherdt/scheme-lsp-server";
     description = "LSP server for Guile";
diff --git a/pkgs/by-name/gu/guile-lzlib/package.nix b/pkgs/by-name/gu/guile-lzlib/package.nix
index 5a37bb872d52..b655dc344060 100644
--- a/pkgs/by-name/gu/guile-lzlib/package.nix
+++ b/pkgs/by-name/gu/guile-lzlib/package.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
   # tests fail on darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  guileImportsCheck = [ "lzlib" ];
+
   meta = {
     description = "GNU Guile library providing bindings to lzlib";
     homepage = "https://notabug.org/guile-lzlib/guile-lzlib";
diff --git a/pkgs/by-name/gu/guile-lzma/package.nix b/pkgs/by-name/gu/guile-lzma/package.nix
index 24937c6df93f..0fc0b858e60a 100644
--- a/pkgs/by-name/gu/guile-lzma/package.nix
+++ b/pkgs/by-name/gu/guile-lzma/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   # In procedure bytevector-u8-ref: Argument 2 out of range
   dontStrip = stdenv.hostPlatform.isDarwin;
 
+  guileImportsCheck = [ "lzma" ];
+
   meta = {
     homepage = "https://ngyro.com/software/guile-lzma.html";
     description = "Guile wrapper for lzma library";
diff --git a/pkgs/by-name/gu/guile-quickcheck/package.nix b/pkgs/by-name/gu/guile-quickcheck/package.nix
index c42ba9c6825b..ee0238926b3a 100644
--- a/pkgs/by-name/gu/guile-quickcheck/package.nix
+++ b/pkgs/by-name/gu/guile-quickcheck/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  guileImportsCheck = [ "quickcheck" ];
+
   meta = {
     homepage = "https://ngyro.com/software/guile-quickcheck.html";
     description = "Guile library providing tools for randomized, property-based testing";
diff --git a/pkgs/by-name/gu/guile-semver/package.nix b/pkgs/by-name/gu/guile-semver/package.nix
index 163f77cd61d7..f7d7f1578737 100644
--- a/pkgs/by-name/gu/guile-semver/package.nix
+++ b/pkgs/by-name/gu/guile-semver/package.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  guileImportsCheck = [ "semver" ];
+
   meta = {
     description = "GNU Guile library implementing Semantic Versioning 2.0.0";
     homepage = "https://ngyro.com/software/guile-semver.html";
diff --git a/pkgs/by-name/gu/guile-sjson/package.nix b/pkgs/by-name/gu/guile-sjson/package.nix
index 1f7ddaa7eab2..412b1930ad1c 100644
--- a/pkgs/by-name/gu/guile-sjson/package.nix
+++ b/pkgs/by-name/gu/guile-sjson/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
     guile
   ];
 
+  guileImportsCheck = [ "sjson" ];
+
   meta = {
     description = "S-expression based json reader/writer for Guile";
     homepage = "https://gitlab.com/dustyweb/guile-sjson";
diff --git a/pkgs/by-name/gu/guile-sqlite3/package.nix b/pkgs/by-name/gu/guile-sqlite3/package.nix
index 0ad42497517e..884163b0c365 100644
--- a/pkgs/by-name/gu/guile-sqlite3/package.nix
+++ b/pkgs/by-name/gu/guile-sqlite3/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  guileImportsCheck = [ "sqlite3" ];
+
   meta = {
     homepage = "https://notabug.org/guile-sqlite3/guile-sqlite3";
     description = "Guile bindings for the SQLite3 database engine";
diff --git a/pkgs/by-name/gu/guile-zlib/package.nix b/pkgs/by-name/gu/guile-zlib/package.nix
index 2acf28468ae8..8455a1de42a8 100644
--- a/pkgs/by-name/gu/guile-zlib/package.nix
+++ b/pkgs/by-name/gu/guile-zlib/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  guileImportsCheck = [ "zlib" ];
+
   meta = {
     description = "GNU Guile library providing bindings to zlib";
     homepage = "https://notabug.org/guile-zlib/guile-zlib";
diff --git a/pkgs/by-name/gu/guile-zstd/package.nix b/pkgs/by-name/gu/guile-zstd/package.nix
index 68866a483a8e..9c8b9b7dd52d 100644
--- a/pkgs/by-name/gu/guile-zstd/package.nix
+++ b/pkgs/by-name/gu/guile-zstd/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  guileImportsCheck = [ "zstd" ];
+
   meta = {
     description = "GNU Guile library providing bindings to zstd";
     homepage = "https://notabug.org/guile-zstd/guile-zstd";
