From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmpdclient: enable tests
Date: Wed, 23 Jul 2025 00:17:38 +0000
Message-ID: <427605.patch.58b1241a3952@nixpkgs.nixlore.dev>
In-Reply-To: <427605@nixpkgs.nixlore.dev>
References: <427605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427605/commits/58b1241a39524a54be8c25b960f7bdcfbfed66aa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmpdclient/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/li/libmpdclient/package.nix b/pkgs/by-name/li/libmpdclient/package.nix
index fcc8c2636a47..877143c66caa 100644
--- a/pkgs/by-name/li/libmpdclient/package.nix
+++ b/pkgs/by-name/li/libmpdclient/package.nix
@@ -5,6 +5,8 @@
   meson,
   ninja,
   stdenv,
+  pkg-config,
+  check,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,6 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
       fixDarwinDylibNames
     ];
 
+  nativeCheckInputs = [
+    pkg-config
+    check
+  ];
+
+  mesonFlags = lib.optional finalAttrs.doCheck (lib.strings.mesonBool "test" true);
+
+  doCheck = true;
+
   meta = {
     description = "Client library for MPD (music player daemon)";
     homepage = "https://www.musicpd.org/libs/libmpdclient/";
