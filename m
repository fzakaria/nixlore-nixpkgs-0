From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/38] gnutls: nettle -> nettle_4
Date: Mon, 07 Dec 2026 22:58:03 +0000
Message-ID: <598990.patch.40c8cc6b597b@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/40c8cc6b597b58233c0bfae1b0bc0141efa7dc68
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225803.7tie4N3l1JOrsqXDjTU7BSL9vAwMf91LjY4Sw_-ZmZ4@z>

Nettle 4 gets found by configure and satisfies the dependency requirements.
`ldd $out/lib/libgnutls.so` confirms `nettle_4` is linked into gnutls.
---
 pkgs/by-name/gn/gnutls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index df21d5943035..263751d022f6 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   zlib,
   libtasn1,
-  nettle,
+  nettle_4,
   pkg-config,
   perl,
   gmp,
@@ -171,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
     util-linux
   ];
 
-  propagatedBuildInputs = [ nettle ];
+  propagatedBuildInputs = [ nettle_4 ];
 
   strictDeps = true;
 
