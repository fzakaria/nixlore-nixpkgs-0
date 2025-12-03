From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_compat: 1.2.70 -> 1.2.72
Date: Wed, 03 Dec 2025 16:56:56 +0000
Message-ID: <467531.patch.e14841b8100a@nixpkgs.nixlore.dev>
In-Reply-To: <467531@nixpkgs.nixlore.dev>
References: <467531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467531/commits/e14841b8100af8364367673aa7e8d1c9e9397d03
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sd/SDL_compat/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
index c47b15a164ab..1ee22a2e3e9b 100644
--- a/pkgs/by-name/sd/SDL_compat/package.nix
+++ b/pkgs/by-name/sd/SDL_compat/package.nix
@@ -4,7 +4,6 @@
   cmake,
   darwin,
   fetchFromGitHub,
-  fetchpatch2,
   libGLU,
   libiconv,
   libX11,
@@ -28,13 +27,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_compat";
-  version = "1.2.70";
+  version = "1.2.72";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "sdl12-compat";
     rev = "release-" + finalAttrs.version;
-    hash = "sha256-vmbkeBpuzgq1B/6rp9/Gy8+Y7aF5uz8lC/mK0uA9v7I=";
+    hash = "sha256-dTBsbLJFQSaWWhn1+CCQopq7sBONxvlaAximmo3iYVM=";
   };
 
   nativeBuildInputs = [
@@ -90,12 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
     # adds their include and library paths to environment variables. The sdl-config
     # is patched to use these variables to produce correct flags for compiler.
     ./find-headers.patch
-
-    # https://github.com/libsdl-org/sdl12-compat/issues/382
-    (fetchpatch2 {
-      url = "https://github.com/libsdl-org/sdl12-compat/commit/bef8f7412dd44edc4f7e14dc35d3b20399e25496.patch?full_index=1";
-      hash = "sha256-5kJawjmA8C3uH3OIXHmqQjnIRtoTJtXmm3iLxG3e1qc=";
-    })
   ];
   setupHook = ./setup-hook.sh;
 
