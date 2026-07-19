From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgsStatic.shishi: fix build
Date: Sun, 19 Jul 2026 01:37:34 +0000
Message-ID: <543385.patch.9db57822fd10@nixpkgs.nixlore.dev>
In-Reply-To: <543385@nixpkgs.nixlore.dev>
References: <543385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543385/commits/9db57822fd10ea69930770e29b9b714af4fb8eb5
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shishi/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shishi/package.nix b/pkgs/by-name/sh/shishi/package.nix
index 126e35f49ed1..6463f455c971 100644
--- a/pkgs/by-name/sh/shishi/package.nix
+++ b/pkgs/by-name/sh/shishi/package.nix
@@ -14,6 +14,7 @@
   libidn,
   useGnutls ? lib.meta.availableOn stdenv.hostPlatform gnutls,
   gnutls,
+  pkgsStatic,
 }:
 
 let
@@ -60,7 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
     (enableFeature true "arcfour")
   ];
 
-  env.NIX_CFLAGS_COMPILE = optionalString stdenv.hostPlatform.isDarwin "-DBIND_8_COMPAT";
+  env.NIX_CFLAGS_COMPILE = toString [
+    (optionalString stdenv.hostPlatform.isDarwin "-DBIND_8_COMPAT")
+    # gnulib's crc.c exports a "crc32" symbol (unused by shishi, which only calls crc32_update_no_xor).
+    # On static builds it conflicts with "crc32" from zlib (transitive dependency of gnutls).
+    (optionalString stdenv.hostPlatform.isStatic "-Dcrc32=shishi_gnulib_crc32")
+  ];
 
   doCheck = true;
 
@@ -84,6 +90,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  passthru = {
+    tests = {
+      static = pkgsStatic.shishi;
+    };
+  };
+
   meta = {
     homepage = "https://www.gnu.org/software/shishi/";
     description = "Implementation of the Kerberos 5 network security system";
