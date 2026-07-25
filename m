From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckan: remove gtk2
Date: Sat, 25 Jul 2026 16:15:31 +0000
Message-ID: <545661.patch.b0cce1906345@nixpkgs.nixlore.dev>
In-Reply-To: <545661@nixpkgs.nixlore.dev>
References: <545661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545661/commits/b0cce190634590d6f9622b37498538c2d3fd0c5c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ck/ckan/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/ck/ckan/package.nix b/pkgs/by-name/ck/ckan/package.nix
index 3b54608150a7..bcfede0f034f 100644
--- a/pkgs/by-name/ck/ckan/package.nix
+++ b/pkgs/by-name/ck/ckan/package.nix
@@ -4,8 +4,6 @@
   fetchurl,
   makeWrapper,
   mono,
-  gtk2,
-  curl,
   imagemagick,
   copyDesktopItems,
   makeDesktopItem,
@@ -36,11 +34,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ mono ];
 
-  libraries = lib.makeLibraryPath [
-    gtk2
-    curl
-  ];
-
   dontBuild = true;
 
   installPhase = ''
@@ -51,8 +44,7 @@ stdenv.mkDerivation rec {
     done
     install -m 644 -D $src $out/bin/ckan.exe
     makeWrapper ${mono}/bin/mono $out/bin/ckan \
-      --add-flags $out/bin/ckan.exe \
-      --set LD_LIBRARY_PATH $libraries
+      --add-flags $out/bin/ckan.exe
     runHook postInstall
   '';
 
