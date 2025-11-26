From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shadowsocks-libev: fix compilation with mbedtls 3
Date: Wed, 26 Nov 2025 21:00:02 +0000
Message-ID: <465369.patch.e7fa45472907@nixpkgs.nixlore.dev>
In-Reply-To: <465369@nixpkgs.nixlore.dev>
References: <465369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465369/commits/e7fa45472907c9df79a0c74bfa92091455383a74
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mbedtls_2 is no longer maintained. Backport an upstream patch to fix
compilation with mbedtls 3, and replace mbedtls_2 in buildInputs with
mbedtls.
---
 pkgs/by-name/sh/shadowsocks-libev/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadowsocks-libev/package.nix b/pkgs/by-name/sh/shadowsocks-libev/package.nix
index a5bea07b56f5..f324d0cda36c 100644
--- a/pkgs/by-name/sh/shadowsocks-libev/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-libev/package.nix
@@ -2,9 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   libsodium,
-  mbedtls_2,
+  mbedtls,
   libev,
   c-ares,
   pcre,
@@ -28,9 +29,16 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/shadowsocks/shadowsocks-libev/commit/9afa3cacf947f910be46b69fc5a7a1fdd02fd5e6.patch";
+      hash = "sha256-rpWXe8f95UU1DjQpbKMVMwA6r5yGVaDHwH/iWxW7wcw=";
+    })
+  ];
+
   buildInputs = [
     libsodium
-    mbedtls_2
+    mbedtls
     libev
     c-ares
     pcre
