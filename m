From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haproxy: remove quictls support
Date: Tue, 25 Nov 2025 18:12:29 +0000
Message-ID: <465011.patch.94201defa919@nixpkgs.nixlore.dev>
In-Reply-To: <465011@nixpkgs.nixlore.dev>
References: <465011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465011/commits/94201defa9195eb8b7ef7babcb4ec02428a433e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QuicTLS was a fork of OpenSSL which ended development in April 2025 and
is stuck at an OpenSSL 3.3.0 base commit.

The resulting QUIC functionality has been merged into and released in
OpenSSL 3.5.0.

(cherry picked from commit c557ebe0dba620cf9a29071fff5d9d6f65ab8df5)
---
 pkgs/by-name/ha/haproxy/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index 0998f1f775c6..67a6bbe0ffc9 100644
--- a/pkgs/by-name/ha/haproxy/package.nix
+++ b/pkgs/by-name/ha/haproxy/package.nix
@@ -2,18 +2,16 @@
   useLua ? true,
   usePcre ? true,
   withPrometheusExporter ? true,
-  sslLibrary ? "quictls",
+  sslLibrary ? "openssl",
   stdenv,
   lib,
   fetchurl,
-  fetchpatch,
   nixosTests,
   zlib,
   libxcrypt,
   aws-lc,
   libressl,
   openssl,
-  quictls,
   wolfssl,
   lua5_4,
   pcre2,
@@ -23,7 +21,6 @@ assert lib.assertOneOf "sslLibrary" sslLibrary [
   "aws-lc"
   "libressl"
   "openssl"
-  "quictls"
   "wolfssl"
 ];
 let
@@ -32,7 +29,6 @@ let
       aws-lc
       libressl
       openssl
-      quictls
       ;
     wolfssl = wolfssl.override {
       variant = "haproxy";
