From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openexr_2,ilmbase: drop
Date: Wed, 02 Sep 2026 08:10:15 +0000
Message-ID: <557460.rc3912054664@nixpkgs.nixlore.dev>
In-Reply-To: <557460.patch.9b6006cbb43f@nixpkgs.nixlore.dev>
References: <557460@nixpkgs.nixlore.dev> <557460.patch.9b6006cbb43f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557460#discussion_r3912054664
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
> @@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
>      nativefiledialog-extended
>      nlohmann_json
>      opencolorio
> -    openexr_2
> +    openexr

Okay, hold on, this looks weird.

Running my [`nix-check-deps`](https://github.com/LordGrimmauld/nix-check-deps) against this:
```
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/q1rag0f6z05g17q391drqqhrbvw6fi1j-freetype-2.14.3.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/0629y6akan58f53scvigczkig4ydgw8l-openexr-3.4.13.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/l8csljk9jmxr8mqpq8gsa74i72yn0ai1-sdl2-compat-2.32.70.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/94dk19my73l6sxfqrmyjfk7grv81l6nw-plutovg-1.3.3.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/r3h51c2601y4nvzrlkkj0j5qv9ydx8wq-libtiff-4.7.2.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/9ma1xlylgns5jga8vh2i65hpjcbrdrai-lunasvg-3.5.0.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/qb3cxy33gv1wndmskcw9n4zqhxd70945-libpng-apng-1.6.58.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/95319mkdjvqyl3ic6c1grmyc11kfgnj1-zstd-1.5.7.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/a0zbwvr9x4dmk0p4764b1njhr4xqxh1g-openssl-3.6.3.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/9268df6yv1nmkijanzb5rg8jkx3dlipq-libjpeg-turbo-3.1.4.1.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/z5j3r1vb51v7kcdlnb8kgwxj3m55v8c9-zlib-1.3.2.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/d370b9hbls0nlbmrvryfvs5ssj6x3wg0-bzip2-1.0.8.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/rmczfcibk4bvhrp88x5rhpd5pgdrdxms-nativefiledialog-extended-1.3.0.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/dd7xzswdia2qbqj18lc2jb4a6vvp3vrl-ffmpeg-7.1.5.drv
/nix/store/53c2mvacglyr0fw6rds4y708j7xz4qz1-djv-3.1.1.drv has unused dependency: /nix/store/b01vwixci0nkqjb2zgm3a0g5lj9s0ys8-xz-5.8.3.drv
```
Now, *some* of these are false positives and are actually required (at least to make cmake configure pass, i didn't look at the actual code using these things yet). However, quite a few (`openexr` included) are not actually required at all. Some should maybe be propagated by `feather-tk`, but keeping those here for now is probably fine.

A build with the following patch still passes, with `diffoscope` only showing regular build impurities, no functional changes:
```diff
diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
index d96d444f6979..761dc382c5e5 100644
--- a/pkgs/by-name/dj/djv/package.nix
+++ b/pkgs/by-name/dj/djv/package.nix
@@ -4,30 +4,21 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  bzip2,
   feather-tk,
   ffmpeg_7,
   freetype,
   glfw,
   imath,
   libGL,
-  libjpeg,
-  libtiff,
-  libpng,
   lunasvg,
   minizip-ng,
   nativefiledialog-extended,
   nlohmann_json,
   opencolorio,
-  openexr,
-  openssl,
   opentimelineio,
   plutovg,
   SDL2,
   tlrender,
-  xz,
-  zlib,
-  zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -54,32 +45,26 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    bzip2
     feather-tk
     ffmpeg_7
     freetype
     glfw
     imath
     tlrender
-    libjpeg
     libGL
-    libpng
-    libtiff
     lunasvg
     minizip-ng
     nativefiledialog-extended
     nlohmann_json
     opencolorio
-    openexr
-    openssl
     opentimelineio
     plutovg
     SDL2
-    xz
-    zlib
-    zstd
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # GLFW requires a working X11 session.
   doCheck = false;
```

I am not too keen on introducing dependencies on `openexr` if we can just remove the dependency entirely. Yes, this is better than `openexr_2` with all its CVEs, but i don't like it.

As to how i found this: I got skeptical seeing 4 compression libraries and openssl in one project for images. There are projects where that is legitimate, but being weary of crazy dependencies pays off occasionally.
