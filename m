From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrcpy: remove patch
Date: Fri, 03 Apr 2026 00:40:36 +0000
Message-ID: <506174.patch.a0e7aa51d556@nixpkgs.nixlore.dev>
In-Reply-To: <506174@nixpkgs.nixlore.dev>
References: <506174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506174/commits/a0e7aa51d5563fe278fb1ac588bcc578567fca78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77b009de748951997ffd647e4fa7d51cd0a0a45e)
---
 pkgs/by-name/sc/scrcpy/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/sc/scrcpy/package.nix b/pkgs/by-name/sc/scrcpy/package.nix
index c61ddeb94b7a..34621b2637ac 100644
--- a/pkgs/by-name/sc/scrcpy/package.nix
+++ b/pkgs/by-name/sc/scrcpy/package.nix
@@ -35,14 +35,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-5yd4YHVJH5+iBN5z0SYdTB0ay6vY4XwM/CCDjbEux74=";
   };
 
-  #   display.c: When run without a hardware accelerator, this allows the command to continue working rather than failing unexpectedly.
-  #   This can happen when running on non-NixOS because then scrcpy seems to have a hard time using the host OpenGL-supporting hardware.
-  #   It would be better to fix the OpenGL problem, but that seems much more intrusive.
-  postPatch = ''
-    substituteInPlace app/src/display.c \
-      --replace "SDL_RENDERER_ACCELERATED" "SDL_RENDERER_ACCELERATED || SDL_RENDERER_SOFTWARE"
-  '';
-
   nativeBuildInputs = [
     makeWrapper
     meson
