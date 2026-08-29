From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafx2: modernize
Date: Sat, 29 Aug 2026 01:58:17 +0000
Message-ID: <557582.patch.1c429149aa89@nixpkgs.nixlore.dev>
In-Reply-To: <557582@nixpkgs.nixlore.dev>
References: <557582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557582/commits/1c429149aa893032c545cfb4d5c2575b1b61d29f
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafx2/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grafx2/package.nix b/pkgs/by-name/gr/grafx2/package.nix
index a7505811a3f9..83dfd7878094 100644
--- a/pkgs/by-name/gr/grafx2/package.nix
+++ b/pkgs/by-name/gr/grafx2/package.nix
@@ -9,6 +9,7 @@
   fontconfig,
   libpng,
   libtiff,
+  libx11,
   lua5,
   pkg-config,
   zlib,
@@ -31,12 +32,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace misc/unix/grafx2.desktop \
-      --replace "Exec=grafx2" "Exec=grafx2-sdl"
+      --replace-fail "Exec=grafx2" "Exec=grafx2-sdl"
   '';
 
   nativeBuildInputs = [
     installShellFiles
     pkg-config
+    SDL # for sdl-config
   ];
 
   buildInputs = [
@@ -46,11 +48,13 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     libpng
     libtiff
+    libx11
     lua5
     zlib
   ];
 
-  strictDeps = false; # Why??
+  strictDeps = true;
+  __structuredAttrs = true;
 
   makeFlags = [ "--directory=src" ];
   installFlags = [
