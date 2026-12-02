From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcddb: add patch for socket pointer types
Date: Wed, 02 Dec 2026 20:21:59 +0000
Message-ID: <596791.patch.4dd2a668985c@nixpkgs.nixlore.dev>
In-Reply-To: <596791@nixpkgs.nixlore.dev>
References: <596791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596791/commits/4dd2a668985c6f07bdc4497854c7249d8a2380a6
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of applying a gcc-only warning flag, let's fetch a patch to fix
the issue. this also fixes the build with clang 23.
---
 pkgs/by-name/li/libcddb/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libcddb/package.nix b/pkgs/by-name/li/libcddb/package.nix
index 0a79e0daae11..527cfae6fe09 100644
--- a/pkgs/by-name/li/libcddb/package.nix
+++ b/pkgs/by-name/li/libcddb/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   libiconv,
 }:
 
@@ -14,6 +15,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0fr21a7vprdyy1bq6s99m0x420c9jm5fipsd63pqv8qyfkhhxkim";
   };
 
+  patches = [
+    # fix build with gcc 14 and clang 23
+    (fetchpatch {
+      name = "fix-socket-pointer-types.patch";
+      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-libs/libcddb/files/libcddb-1.3.2-c99.patch?id=9ac0362c574177fffdecb1c7e63c6dfbf3b379de";
+      hash = "sha256-rYSeNQgYP8CY4WopFpfKpD18MU19kkFFSGcoengUP1M=";
+    })
+  ];
+
   buildInputs = [ libiconv ];
 
   configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
@@ -21,10 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     "ac_cv_func_realloc_0_nonnull=yes"
   ];
 
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-  };
-
   doCheck = false; # fails 3 of 5 tests with locale errors
 
   meta = {
