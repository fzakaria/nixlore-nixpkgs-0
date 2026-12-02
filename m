From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanilla-wiiu: 0-unstable-2026-11-20 -> 0-unstable-2026-11-30
Date: Wed, 02 Dec 2026 07:22:25 +0000
Message-ID: <596460.patch.b98cc4e474cf@nixpkgs.nixlore.dev>
In-Reply-To: <596460@nixpkgs.nixlore.dev>
References: <596460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596460/commits/b98cc4e474cfd3b1f029a9bad753f0d29db4d18d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../va/vanilla-wiiu/fix-sdl2-include.patch      | 17 -----------------
 pkgs/by-name/va/vanilla-wiiu/package.nix        |  7 +++----
 2 files changed, 3 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/by-name/va/vanilla-wiiu/fix-sdl2-include.patch

diff --git a/pkgs/by-name/va/vanilla-wiiu/fix-sdl2-include.patch b/pkgs/by-name/va/vanilla-wiiu/fix-sdl2-include.patch
deleted file mode 100644
index ea6291f4836b..000000000000
--- a/pkgs/by-name/va/vanilla-wiiu/fix-sdl2-include.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/gui/ui/ui_sdl.c b/gui/ui/ui_sdl.c
-index 023165d..09bf82e 100644
---- a/gui/ui/ui_sdl.c
-+++ b/gui/ui/ui_sdl.c
-@@ -5,9 +5,9 @@
- #include <SDL2/SDL.h>
- #include <SDL2/SDL_hints.h>
- #include <SDL2/SDL_syswm.h>
--#include <SDL_image.h>
--#include <SDL_power.h>
--#include <SDL_ttf.h>
-+#include <SDL2/SDL_image.h>
-+#include <SDL2/SDL_power.h>
-+#include <SDL2/SDL_ttf.h>
- #include <pthread.h>
- #include <vanilla.h>
- #include <libavutil/hwcontext.h>
diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix
index 36ab8b3154ef..545f258ee219 100644
--- a/pkgs/by-name/va/vanilla-wiiu/package.nix
+++ b/pkgs/by-name/va/vanilla-wiiu/package.nix
@@ -24,13 +24,13 @@
 }:
 stdenv.mkDerivation {
   pname = "vanilla-wiiu";
-  version = "0-unstable-2026-11-20";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "vanilla-wiiu";
     repo = "vanilla";
-    rev = "a2151e11c7384490ab5ef64ee125ca98c5ef106f";
-    hash = "sha256-tQvAsHo+QD3iy+cnrWu0x8abi6NYglNOU9n0j65SCAI=";
+    rev = "dd448ec4b85a97e055b8ede3c5df799dd5ce9f0f";
+    hash = "sha256-vyARuyUPwxWXisQYqEXWlyLtpPLJgdKQFBGTCdyxM5c=";
   };
 
   strictDeps = true;
@@ -60,7 +60,6 @@ stdenv.mkDerivation {
   ];
 
   patches = [
-    ./fix-sdl2-include.patch
     (replaceVars ./override-drc-hostap.patch {
       hostap = fetchFromGitHub {
         owner = "vanilla-wiiu";
