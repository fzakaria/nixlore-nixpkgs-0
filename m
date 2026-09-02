From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: add echSupport flag
Date: Wed, 02 Sep 2026 13:09:09 +0000
Message-ID: <559139.patch.6e80e13948e2@nixpkgs.nixlore.dev>
In-Reply-To: <559139@nixpkgs.nixlore.dev>
References: <559139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559139/commits/6e80e13948e2298e6af1fb39dfb4f14bbb8ae955
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlMinimal/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 8856f125d1e9..a29958157ef3 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -56,8 +56,10 @@
   zlib,
   zstdSupport ? false,
   zstd,
+  echSupport ? false,
 
   # for passthru.tests
+  curl,
   coeurl,
   curlpp,
   haskellPackages,
@@ -84,6 +86,10 @@ assert
     ]) > 1
   );
 
+# Encrypted Client Hello (ECH) support requires at least OpenSSL 4.0 or rustls.
+assert
+  echSupport -> (opensslSupport && lib.versionAtLeast openssl.version "4.0.0") || rustlsSupport;
+
 let
   isCross = !lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform;
 in
@@ -209,6 +215,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature ldapSupport "ldap")
     (lib.enableFeature ldapSupport "ldaps")
     (lib.enableFeature websocketSupport "websockets")
+    (lib.enableFeature echSupport "ech")
     # --with-ca-fallback is only supported for openssl https://github.com/curl/curl/blame/curl-8_16_0/acinclude.m4#L1258
     (lib.withFeature opensslSupport "ca-fallback")
     (lib.withFeature http3Support "nghttp3")
@@ -217,6 +224,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeature rustlsSupport "rustls")
     (lib.withFeature zstdSupport "zstd")
     (lib.withFeature pslSupport "libpsl")
+
     (lib.withFeatureAs brotliSupport "brotli" (lib.getDev brotli))
     (lib.withFeatureAs gnutlsSupport "gnutls" (lib.getDev gnutls))
     (lib.withFeatureAs idnSupport "libidn2" (lib.getDev libidn2))
@@ -307,6 +315,11 @@ stdenv.mkDerivation (finalAttrs: {
         withCheck = finalAttrs.finalPackage.overrideAttrs (_: {
           doCheck = true;
         });
+        ech = curl.override {
+          echSupport = true;
+          opensslSupport = false;
+          rustlsSupport = true;
+        };
         fetchpatch = tests.fetchpatch.simple.override {
           fetchpatch = (fetchpatch.override { fetchurl = useThisCurl fetchurl; }) // {
             version = 1;
