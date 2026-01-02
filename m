From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] jackmix: 0.6.0 -> 0.6.1-unstable-2024-03-26
Date: Fri, 02 Jan 2026 12:51:23 +0000
Message-ID: <476232.patch.3f845bfe16cb@nixpkgs.nixlore.dev>
In-Reply-To: <476232@nixpkgs.nixlore.dev>
References: <476232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476232/commits/3f845bfe16cbdbada761d68b2dd056936c8f4bb7
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.6.0 did not build anymore without lash.
lash has not been maintained upstream since 2009, and it doesn't build
with GCC 15
---
 pkgs/by-name/ja/jackmix/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ja/jackmix/package.nix b/pkgs/by-name/ja/jackmix/package.nix
index 9da49c9ca2c4..67b8d8967cd4 100644
--- a/pkgs/by-name/ja/jackmix/package.nix
+++ b/pkgs/by-name/ja/jackmix/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   pkg-config,
   scons,
-  lash,
   libjack2,
   jack ? libjack2,
   alsa-lib,
@@ -14,22 +13,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jackmix";
-  version = "0.6.0";
+  version = "0.6.1-unstable-2024-03-26";
 
   src = fetchFromGitHub {
     owner = "kampfschlaefer";
     repo = "jackmix";
-    tag = finalAttrs.version;
-    sha256 = "0p59411vk38lccn24r7nih10jpgg9i46yc26zpc3x13amxwwpd4h";
+    rev = "f0f29a7111f704f369f1ecd6c29a713ce21f767a";
+    hash = "sha256-6dz7U6umkdBOLx1MQOEeY51OrEtKlFpVMBudBTe6ehM=";
   };
 
   patches = [
     ./no_error.patch
-    (fetchpatch {
-      name = "sconstruct-python3.patch";
-      url = "https://github.com/kampfschlaefer/jackmix/commit/3a0c868b267728fdbc69cc3dc1941edac27d97f6.patch";
-      hash = "sha256-MLgxIiZ0+C1IVEci9Q347DR+SJUlPG2N3iPvuhRptJU=";
-    })
   ];
 
   nativeBuildInputs = [
@@ -39,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libsForQt5.qtbase
-    lash
     jack
     alsa-lib
   ];
