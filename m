From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez-headers: add bluez to passthru.tests
Date: Sat, 08 Aug 2026 12:17:04 +0000
Message-ID: <550467.patch.dfa0d040f7f0@nixpkgs.nixlore.dev>
In-Reply-To: <550467@nixpkgs.nixlore.dev>
References: <550467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550467/commits/dfa0d040f7f0b5e16ea933be108356500e973317
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez-headers/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bl/bluez-headers/package.nix b/pkgs/by-name/bl/bluez-headers/package.nix
index 06e4aa0aae1e..f7fe5582a8e6 100644
--- a/pkgs/by-name/bl/bluez-headers/package.nix
+++ b/pkgs/by-name/bl/bluez-headers/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bluez,
 }:
 
 # This package only provides the bluetooth headers from the bluez package
@@ -28,6 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     cp -rv lib/* "$out/include/"
   '';
 
+  passthru.tests = {
+    inherit bluez; # inherits bluez-headers.src
+  };
+
   meta = {
     homepage = "https://www.bluez.org/";
     description = "Official Linux Bluetooth protocol stack";
