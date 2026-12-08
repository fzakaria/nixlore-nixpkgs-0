From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups: build with openssl
Date: Tue, 08 Dec 2026 21:53:28 +0000
Message-ID: <599589.patch.2a2e338fb402@nixpkgs.nixlore.dev>
In-Reply-To: <599589@nixpkgs.nixlore.dev>
References: <599589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599589/commits/2a2e338fb402254ef8fc63da0ee14d35e3d503e4
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSSL is supported by cups upstream [1]. OpenSSL is better maintained
than gnutls and already supports PQC.

[1] https://github.com/OpenPrinting/cups/blob/ef80eeaea51430a055948240eea3f28ef5354edf/config-scripts/cups-tls.m4#L12
---
 pkgs/by-name/cu/cups/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 2a39faf06a7e..39385402ce96 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -17,7 +17,7 @@
   gmp,
   darwin,
   libusb1 ? null,
-  gnutls ? null,
+  openssl ? null,
   avahi ? null,
   libpaper ? null,
   coreutils,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libtiff
     libusb1
-    gnutls
+    openssl
     libpaper
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -100,7 +100,10 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-dbusdir=${placeholder "out"}/share/dbus-1"
   ]
   ++ lib.optional (libusb1 != null) "--enable-libusb"
-  ++ lib.optional (gnutls != null) "--enable-ssl"
+  ++ lib.optionals (openssl != null) [
+    "--enable-ssl"
+    "--with-tls=openssl"
+  ]
   ++ lib.optional (avahi != null) "--enable-avahi"
   ++ lib.optional (libpaper != null) "--enable-libpaper";
 
