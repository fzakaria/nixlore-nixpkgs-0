From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Fri, 10 Apr 2026 23:56:13 +0000
Message-ID: <474696.c4227382375@nixpkgs.nixlore.dev>
In-Reply-To: <474696@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#issuecomment-4227382375
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It looks like it couldn't find the audio libraries so there was no audio. This seems to fix it for me but I'm not sure this is the best way to do this.
> > ```nix
> > qtWrapperArgs = [
> >   "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [libpulseaudio pipewire]}"
> > ];
> > ```
>
> Audio is also broken for me in the "raw" shadps4 package.
>
> ```
> [Lib.AudioOut] <Error> (MOMainThread) sdl_audio_out.cpp:275 OpenDevice: Failed to create SDL audio stream: Audio subsystem is not initialized
> [Lib.AudioOut] <Error> (MOMainThread) sdl_audio_out.cpp:67 SDLPortBackend: Failed to initialize SDL audio backend
> ```
>
> I used steam-run as a workaround but a similar fix could possibly solve this.

I noticed this as well and ended up fixing it; I believe the `LD_LIBRARY_PATH` should be on `shadps4` instead. I rebased my changes onto the new version of this PR. Also `zenity` is required or else `shadps4` will crash when it tries to open a `zenity` dialog. Here's the new patch if you want to include this. @ryand56
```diff
diff --git a/pkgs/by-name/sh/shadps4-qt/package.nix b/pkgs/by-name/sh/shadps4-qt/package.nix
index c606dfeb27d9..34c38ef5a052 100644
--- a/pkgs/by-name/sh/shadps4-qt/package.nix
+++ b/pkgs/by-name/sh/shadps4-qt/package.nix
@@ -6,9 +6,6 @@
 
   qt6,
 
-  libpulseaudio,
-  pipewire,
-
   shadps4,
   symlinkJoin,
 }:
@@ -103,15 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postFixup
   '';
 
-  qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        libpulseaudio
-        pipewire
-      ]
-    }"
-  ];
-
   meta = {
     inherit (shadps4.meta)
       platforms
diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index f6287381cceb..464fed1b0986 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  makeWrapper,
 
   nixosTests,
   alsa-lib,
@@ -42,6 +43,7 @@
   vulkan-memory-allocator,
   xbyak,
   xxHash,
+  zenity,
   zlib-ng,
   zydis,
   nix-update-script,
@@ -120,6 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    makeWrapper
   ];
 
   cmakeFlags = [
@@ -138,6 +141,15 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 -t $out/share/applications $src/dist/net.shadps4.shadPS4.desktop
     install -Dm644 -t $out/share/metainfo $src/dist/net.shadps4.shadPS4.metainfo.xml
 
+    wrapProgram $out/bin/shadps4 \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libpulseaudio
+          pipewire
+        ]
+      } \
+      --prefix PATH : ${lib.makeBinPath [ zenity ]}
+
     runHook postInstall
   '';
 

```
