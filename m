From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: add echSupport flag
Date: Tue, 01 Dec 2026 17:11:46 +0000
Message-ID: <596187.patch.e22a6b659482@nixpkgs.nixlore.dev>
In-Reply-To: <596187@nixpkgs.nixlore.dev>
References: <596187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596187/commits/e22a6b659482d54751733ceb09928db76b93d5d2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlMinimal/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index f0218f5b2f3f..98c79b930da5 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -12,6 +12,8 @@
   brotli,
   c-aresSupport ? false,
   c-aresMinimal,
+  echSupport ? false,
+  openssl_4_1,
   gnutlsSupport ? false,
   gnutls,
   gsaslSupport ? false,
@@ -83,6 +85,9 @@ assert
     ]) > 1
   );
 
+assert
+  echSupport -> (opensslSupport && lib.versionAtLeast openssl.version "4.0.0") || rustlsSupport;
+
 let
   isCross = !lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform;
 in
@@ -193,6 +198,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Build without manual
     "--disable-manual"
     (lib.enableFeature c-aresSupport "ares")
+    (lib.enableFeature echSupport "ech")
     (lib.enableFeature ldapSupport "ldap")
     (lib.enableFeature ldapSupport "ldaps")
     (lib.enableFeature websocketSupport "websockets")
@@ -295,6 +301,10 @@ stdenv.mkDerivation (finalAttrs: {
         };
         curlpp = useThisCurl curlpp;
         coeurl = useThisCurl coeurl;
+        ech = finalAttrs.finalPackage.override {
+          echSupport = true;
+          openssl = openssl_4_1;
+        };
         haskell-curl = useThisCurl haskellPackages.curl;
         ocaml-curly = useThisCurl ocamlPackages.curly;
         pycurl = useThisCurl python3.pkgs.pycurl;
