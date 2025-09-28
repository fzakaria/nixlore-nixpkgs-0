From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mapnik: 4.1.1 -> 4.1.2
Date: Sun, 28 Sep 2025 14:13:51 +0000
Message-ID: <446919.patch.f8b2809cc50c@nixpkgs.nixlore.dev>
In-Reply-To: <446919@nixpkgs.nixlore.dev>
References: <446919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446919/commits/f8b2809cc50ceb5eb3bfe52d53d82671d07f3c45
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapnik/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mapnik/package.nix b/pkgs/by-name/ma/mapnik/package.nix
index 974fa8c03a9a..1c96078be752 100644
--- a/pkgs/by-name/ma/mapnik/package.nix
+++ b/pkgs/by-name/ma/mapnik/package.nix
@@ -12,6 +12,7 @@
   gdal,
   harfbuzz,
   icu,
+  libavif,
   libjpeg,
   libpng,
   libtiff,
@@ -25,17 +26,18 @@
   libpq,
   protozero,
   sparsehash,
+  openssl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mapnik";
-  version = "4.1.1";
+  version = "4.1.3";
 
   src = fetchFromGitHub {
     owner = "mapnik";
     repo = "mapnik";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+PCN3bjLGqfK4MF6fWApnSua4Pn/mKo2m9CY8/c5xC4=";
+    hash = "sha256-jbtVJHTAeKGpb6PtcK9Tt4qA6dsECwLSQG9JGsHJjvY=";
     fetchSubmodules = true;
   };
 
@@ -73,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     gdal
     (harfbuzz.override { withIcu = true; })
     icu
+    libavif
     libjpeg
     libpng
     libtiff
@@ -85,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpq
     protozero
     sparsehash
+    openssl
   ];
 
   cmakeFlags = [
