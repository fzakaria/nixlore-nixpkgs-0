From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_mixer: 1.2.12-unstable-2026-05-11 -> 1.2.12-unstable-2026-09-12
Date: Tue, 22 Sep 2026 07:50:02 +0000
Message-ID: <565629.r5275376212@nixpkgs.nixlore.dev>
In-Reply-To: <565629@nixpkgs.nixlore.dev>
References: <565629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565629#pullrequestreview-5275376212
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

upstream change is just an update of a vendor dependency, which we don't use. Checked using diffoscope and the following patch:
```diff
diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index 2aa368ceab19..76186e926de7 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -34,6 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FwDwUPLzuOlokKP91w8dF/BJPG2rFIlgn5kR6Tka0ws=";
   };
 
+  postPatch = ''
+    rm -rf external/*
+  '';
+
   nativeBuildInputs = [
     pkg-config
     # upstream configure is pre-built expecting FHS compliance:
```
We may want to add that patch to the package to make sure it doesn't get used, but this particular update is a no-op.

Additionally doing the following patch:
```diff
diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index 2aa368ceab19..f12f188d87ac 100644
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
@@ -40,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     # ./configure: line 5346: /usr/bin/file: No such file or directory
     autoreconfHook
     SDL # for sdl.m4
+    libmikmod # for libmikmod-config
   ];
 
   buildInputs = [
@@ -50,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libvorbis
     libmpg123
     flac
+    libmikmod
   ];
 
   configureFlags = [
```
enables `mikmod` support *without* depending on the external stuff. We may want to consider doing so, though it is a little questionable to me whether any in-tree users actually use mikmod support considering noone complained in all this time.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
