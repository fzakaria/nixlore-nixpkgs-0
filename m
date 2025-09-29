From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnutls: enable PQC support and modern compression
Date: Mon, 29 Sep 2025 16:19:59 +0000
Message-ID: <447221.patch.eb4f34217c3a@nixpkgs.nixlore.dev>
In-Reply-To: <447221@nixpkgs.nixlore.dev>
References: <447221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447221/commits/eb4f34217c3ae3bdbc3fdc7c510d76520ec2911e
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/gnutls/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index 94fc6870976e..70a99472c100 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -3,8 +3,11 @@
   stdenv,
   fetchurl,
   zlib,
+  brotli,
+  zstd,
   libtasn1,
   nettle,
+  leancrypto,
   pkg-config,
   perl,
   gmp,
@@ -123,6 +126,12 @@ stdenv.mkDerivation rec {
       "--with-unbound-root-key-file=${dns-root-data}/root.key"
       (lib.withFeature withP11-kit "p11-kit")
       (lib.enableFeature cxxBindings "cxx")
+      # enables PQC support
+      "--with-leancrypto"
+      # additional compression format support (brotli)
+      "--with-brotli"
+      # additional compression format support (zstd)
+      "--with-zstd"
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       "--enable-ktls"
@@ -143,6 +152,7 @@ stdenv.mkDerivation rec {
   hardeningDisable = [ "trivialautovarinit" ];
 
   buildInputs = [
+    brotli
     libtasn1
     libidn2
     zlib
@@ -151,6 +161,7 @@ stdenv.mkDerivation rec {
     unbound
     gettext
     libiconv
+    zstd
   ]
   ++ lib.optional withP11-kit p11-kit
   ++ lib.optional (tpmSupport && stdenv.hostPlatform.isLinux) trousers;
@@ -170,7 +181,10 @@ stdenv.mkDerivation rec {
     util-linux
   ];
 
-  propagatedBuildInputs = [ nettle ];
+  propagatedBuildInputs = [
+    leancrypto
+    nettle
+  ];
 
   inherit doCheck;
   # stdenv's `NIX_SSL_CERT_FILE=/no-cert-file.crt` breaks tests.
