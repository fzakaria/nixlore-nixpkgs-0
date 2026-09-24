From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] SDL_mixer: enable mikmod
Date: Thu, 24 Sep 2026 16:05:33 +0000
Message-ID: <566559.patch.66b94cee23ae@nixpkgs.nixlore.dev>
In-Reply-To: <566559@nixpkgs.nixlore.dev>
References: <566559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566559/commits/66b94cee23aefca67ae29362f2f291a54e7f5da8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is basically #80817

Upstream has mikmod in their vendor dir and boasts additional format
support in their README. SDL_sound already uses libmikmod,
so this isn't such a strange dependency to have here.
---
 pkgs/by-name/sd/SDL_mixer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index 0dac3693bd51..a9c65e7dd003 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -8,6 +8,7 @@
   libvorbis,
   pkg-config,
   libmpg123,
+  libmikmod,
   flac,
   autoreconfHook,
   stdenv,
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     # ./configure: line 5346: /usr/bin/file: No such file or directory
     autoreconfHook
     SDL # for sdl.m4
+    libmikmod # for libmikmod-config
   ];
 
   buildInputs = [
@@ -57,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     libvorbis
     libmpg123
     flac
+    libmikmod
   ];
 
   configureFlags = [
