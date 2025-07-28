From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allegro5: support building with SDL
Date: Mon, 28 Jul 2025 19:27:35 +0000
Message-ID: <429173.patch.71b0d9ef4d16@nixpkgs.nixlore.dev>
In-Reply-To: <429173@nixpkgs.nixlore.dev>
References: <429173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429173/commits/71b0d9ef4d161818da14f890d4d688206b203153
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stock allegro5 does not support Wayland. the experimental SDL backend is
one way to enable native Wayland support for allegro applications.

see:
- <https://github.com/liballeg/allegro5/blob/master/README_sdl.txt>
- <https://github.com/liballeg/allegro5/blob/master/CMakeLists.txt#L64>
---
 pkgs/development/libraries/allegro/5.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index 237974c38609..119d777459dd 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -35,8 +35,13 @@
   texinfo,
   xorgproto,
   zlib,
+  # https://github.com/liballeg/allegro5/blob/master/README_sdl.txt
+  useSDL ? false,
+  sdl2-compat ? null,
 }:
 
+assert useSDL -> sdl2-compat != null;
+
 stdenv.mkDerivation rec {
   pname = "allegro";
   version = "5.2.10.1";
@@ -89,6 +94,9 @@ stdenv.mkDerivation rec {
     libXxf86misc
     libXxf86vm
     xorgproto
+  ]
+  ++ lib.optionals useSDL [
+    sdl2-compat
   ];
 
   postPatch = ''
@@ -97,7 +105,12 @@ stdenv.mkDerivation rec {
     sed -e 's@OpenAL/@AL/@g' -i addons/audio/openal.c
   '';
 
-  cmakeFlags = [ "-DCMAKE_SKIP_RPATH=ON" ];
+  cmakeFlags = [
+    "-DCMAKE_SKIP_RPATH=ON"
+  ]
+  ++ lib.optionals useSDL [
+    "ALLEGRO_SDL=ON"
+  ];
 
   outputs = [
     "out"
