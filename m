From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightworks: 2025.1 -> 2025.2
Date: Wed, 17 Jun 2026 22:10:28 +0000
Message-ID: <532797.patch.bced4a03e754@nixpkgs.nixlore.dev>
In-Reply-To: <532797@nixpkgs.nixlore.dev>
References: <532797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532797/commits/bced4a03e7549a28e3ba3d20cc4957112ffe4bab
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add tombert to maintainers.
---
 pkgs/by-name/li/lightworks/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/lightworks/package.nix b/pkgs/by-name/li/lightworks/package.nix
index 26d0fea55968..288e1b8be5bd 100644
--- a/pkgs/by-name/li/lightworks/package.nix
+++ b/pkgs/by-name/li/lightworks/package.nix
@@ -27,6 +27,7 @@
   gmp,
   libdrm,
   libpulseaudio,
+  sndio,
 }:
 let
   fullPath = lib.makeLibraryPath [
@@ -53,18 +54,19 @@ let
     gmp
     libdrm
     libpulseaudio
+    sndio
   ];
 
   lightworks = stdenv.mkDerivation rec {
-    version = "2025.1";
-    rev = "148287";
+    version = "2025.2";
+    rev = "56356";
     pname = "lightworks";
 
     src =
       if stdenv.hostPlatform.system == "x86_64-linux" then
         fetchurl {
-          url = "https://cdn.lwks.com/releases/${version}/lightworks_${version}_r${rev}.deb";
-          sha256 = "sha256-opYbWzZYim5wqSaxDeGmc10XxFkkE521PDB8OULh7Jc=";
+          url = "https://cdn.lwks.com/releases/${version}/Lightworks-${version}-${rev}.deb";
+          sha256 = "sha256-MQsXl10I85qHiOosBEpdrLPq3iIiFlzumQv2R2sXNn8=";
         }
       else
         throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";
@@ -125,6 +127,7 @@ buildFHSEnv {
       antonxy
       vojta001
       kashw2
+      tombert
     ];
     platforms = [ "x86_64-linux" ];
   };
