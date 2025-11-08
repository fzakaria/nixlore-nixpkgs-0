From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] SDL_image: remove pointer-types workaround
Date: Sat, 08 Nov 2025 17:39:26 +0000
Message-ID: <459818.patch.7b13700690a4@nixpkgs.nixlore.dev>
In-Reply-To: <459818@nixpkgs.nixlore.dev>
References: <459818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459818/commits/7b13700690a4b5544c825763e1b2f6af3f24ceb7
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8dc52c844c5dcdf385a267f00ca422baeeeeacf5)
---
 pkgs/by-name/sd/SDL_image/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_image/package.nix b/pkgs/by-name/sd/SDL_image/package.nix
index 83d867e72b3a..b1595498d106 100644
--- a/pkgs/by-name/sd/SDL_image/package.nix
+++ b/pkgs/by-name/sd/SDL_image/package.nix
@@ -49,10 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     libwebp
   ];
 
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-  };
-
   outputs = [
     "out"
     "dev"
