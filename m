From: "Chris Hofstaedtler" <chris.hofstaedtler@deduktiva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsdist: 2.0.10 -> 2.1.3
Date: Tue, 03 Nov 2026 16:57:49 +0000
Message-ID: <582749.patch.cb2d8ad005e0@nixpkgs.nixlore.dev>
In-Reply-To: <582749@nixpkgs.nixlore.dev>
References: <582749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582749/commits/cb2d8ad005e0720ed114459ad814c57cddb94fc0
X-GitHub-Login: zeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.dnsdist.org/changelog.html#change-2.1.3

Adds a patch to avoid test failures when hostname is empty like inside
nix build env. Should land upstream in 2.1.4.
---
 pkgs/by-name/dn/dnsdist/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnsdist/package.nix b/pkgs/by-name/dn/dnsdist/package.nix
index fdc13c162daf..1cf041eaf3db 100644
--- a/pkgs/by-name/dn/dnsdist/package.nix
+++ b/pkgs/by-name/dn/dnsdist/package.nix
@@ -1,6 +1,7 @@
 {
   boost,
   cargo,
+  fetchpatch,
   fetchurl,
   fstrm,
   lib,
@@ -29,13 +30,22 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dnsdist";
-  version = "2.0.10";
+  version = "2.1.3";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/dnsdist-${finalAttrs.version}.tar.xz";
-    hash = "sha256-YKCU155Ci4bl7KGITWi0lb1NA3rw9u/BRI4WvMDTIrw=";
+    hash = "sha256-QcwiSBf/D3dTtG/luBTduSId2dv3bp6xoJ8Bw8XLtKo=";
   };
 
+  patches = [
+    # Fix build without hostname
+    # https://github.com/PowerDNS/pdns/pull/18271 - should become part of 2.1.4
+    (fetchpatch {
+      url = "https://github.com/PowerDNS/pdns/commit/a9833e04ce84a8ebeed4039c7ec5e0e75516406d.patch";
+      relative = "pdns/dnsdistdist";
+      hash = "sha256-aM2xhk8Jesvbn5t+lu8tlb11lHM8thQ3Qf//VTcjri0=";
+    })
+  ];
   nativeBuildInputs = [
     cargo
     pkg-config
@@ -83,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) cargoRoot src;
-    hash = "sha256-O9FKlT8bqDz+rQBocZ5ZWMimYyRTfPrKBxp+hDs10c4=";
+    hash = "sha256-GSfn3qu/LqBP5xtt9CaY4h8GjaIVtlMZe+Mf2bz9KNs=";
   };
 
   cargoRoot = "dnsdist-rust-lib/rust";
