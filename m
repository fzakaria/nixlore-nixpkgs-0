From: "Mikael Brockman" <mikael@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket-minimal: enable Darwin again
Date: Sat, 03 Oct 2026 18:40:43 +0000
Message-ID: <569922.patch.d5739cd3c552@nixpkgs.nixlore.dev>
In-Reply-To: <569922@nixpkgs.nixlore.dev>
References: <569922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569922/commits/d5739cd3c5528783cfbb20ac755cb508185a34ed
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pointer-size configure probe failed at runtime because libz used /libz.1.dylib as its Darwin install name. This was fixed by 2059f74acd03767be9bd0149b904c6585146bb8f. Remove the now-obsolete platform exclusion.
---
 pkgs/by-name/ra/racket/minimal.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ra/racket/minimal.nix b/pkgs/by-name/ra/racket/minimal.nix
index 6b047e3e8f06..05d203da2750 100644
--- a/pkgs/by-name/ra/racket/minimal.nix
+++ b/pkgs/by-name/ra/racket/minimal.nix
@@ -160,10 +160,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ rc-zb ];
     mainProgram = "racket";
     platforms = lib.platforms.all;
-    /*
-      > checking size of void *... 0
-      > Something has gone wrong getting the pointer size; see config.log
-    */
-    badPlatforms = lib.platforms.darwin;
   };
 })
