From: "Chandler Swift" <chandler@chandlerswift.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goaccess: Enable zlib
Date: Wed, 02 Dec 2026 15:25:18 +0000
Message-ID: <596669.patch.6fe3439b3d79@nixpkgs.nixlore.dev>
In-Reply-To: <596669@nixpkgs.nixlore.dev>
References: <596669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596669/commits/6fe3439b3d79bee0bd2dbfba77297dce360161bb
X-GitHub-Login: ChandlerSwift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows reading compressed logs directly without decompressing.
---
 pkgs/by-name/go/goaccess/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/goaccess/package.nix b/pkgs/by-name/go/goaccess/package.nix
index 0fe33d4014c2..368ef6011c6d 100644
--- a/pkgs/by-name/go/goaccess/package.nix
+++ b/pkgs/by-name/go/goaccess/package.nix
@@ -7,6 +7,7 @@
   libmaxminddb,
   ncurses,
   openssl,
+  zlib,
   withGeolocation ? true,
 }:
 
@@ -26,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     ncurses
     openssl
+    zlib
   ]
   ++ lib.optionals withGeolocation [ libmaxminddb ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ gettext ];
@@ -33,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--enable-utf8"
     "--with-openssl"
+    "--with-zlib"
   ]
   ++ lib.optionals withGeolocation [ "--enable-geoip=mmdb" ];
 
