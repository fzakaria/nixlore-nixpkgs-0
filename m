From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curlMinimal: add httpsigSupport
Date: Tue, 15 Sep 2026 22:10:52 +0000
Message-ID: <563728.patch.4911d8c51218@nixpkgs.nixlore.dev>
In-Reply-To: <563728@nixpkgs.nixlore.dev>
References: <563728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563728/commits/4911d8c51218d787b032fede72c3ac0b24e12f55
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curl 8.22 added experimental support for RFC 9421 HTTP Signatures, which
is not enabled by default.
---
 pkgs/by-name/cu/curlMinimal/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index d2f49fdd312b..a81f5ecd2b4a 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -37,6 +37,7 @@
   http3Support ? false,
   nghttp3,
   ngtcp2,
+  httpsigSupport ? false,
   websocketSupport ? false,
   idnSupport ? false,
   libidn2,
@@ -195,6 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature ldapSupport "ldap")
     (lib.enableFeature ldapSupport "ldaps")
     (lib.enableFeature websocketSupport "websockets")
+    (lib.enableFeature httpsigSupport "httpsig")
     # --with-ca-fallback is only supported for openssl https://github.com/curl/curl/blame/curl-8_16_0/acinclude.m4#L1258
     (lib.withFeature opensslSupport "ca-fallback")
     (lib.withFeature http3Support "nghttp3")
