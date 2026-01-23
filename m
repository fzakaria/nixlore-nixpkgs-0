From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3-image: 3.2.6 -> 3.4.0, fix compilation with stb
Date: Fri, 23 Jan 2026 15:45:14 +0000
Message-ID: <482633.r3698216409@nixpkgs.nixlore.dev>
In-Reply-To: <482633@nixpkgs.nixlore.dev>
References: <482633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482633#pullrequestreview-3698216409
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> this is not building anymore with the following log from cmake:

This is because libpng is now always used for PNG images even with stb backend enabled, see https://github.com/libsdl-org/SDL_image/pull/666.

> fixed it by disabling `libpng` when stb is used.

IMO the correct way is to move `libpng` to unconditional `buildInputs` and leave stb enabled to match upstream defaults:
```diff
diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
index 528a06a499..cdce69d3f4 100644
--- a/pkgs/by-name/sd/sdl3-image/package.nix
+++ b/pkgs/by-name/sd/sdl3-image/package.nix
@@ -48,10 +48,10 @@
     libtiff
     libwebp
     libjxl
+    libpng
   ]
   ++ (lib.optional (!stdenv.hostPlatform.isDarwin) libavif)
   ++ (lib.optionals (!enableSTB) [
-    libpng
     libjpeg
   ]);
```
