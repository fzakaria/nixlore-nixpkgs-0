From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl2-compat: fix cross build on mingw
Date: Fri, 22 Aug 2025 14:36:29 +0000
Message-ID: <435897.patch.c5728e977981@nixpkgs.nixlore.dev>
In-Reply-To: <435897@nixpkgs.nixlore.dev>
References: <435897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435897/commits/c5728e977981af067c074685487225fb9c31bd77
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl2-compat/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
index a5d373c12d89..e8890a344cfa 100644
--- a/pkgs/by-name/sd/sdl2-compat/package.nix
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -20,6 +20,8 @@
   SDL_compat,
   ffmpeg,
   qemu,
+
+  x11Support ? !stdenv.hostPlatform.isAndroid && !stdenv.hostPlatform.isWindows,
 }:
 let
   # tray support on sdl3 pulls in gtk3, which is quite an expensive dependency.
@@ -44,8 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     sdl3'
-    libX11
-  ];
+  ]
+  ++ lib.optional x11Support libX11;
 
   checkInputs = [ libGL ];
 
