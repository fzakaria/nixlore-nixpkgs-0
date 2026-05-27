From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretendard: use installFonts
Date: Wed, 27 May 2026 20:50:05 +0000
Message-ID: <525009.patch.71d0da49157d@nixpkgs.nixlore.dev>
In-Reply-To: <525009@nixpkgs.nixlore.dev>
References: <525009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525009/commits/71d0da49157ddb2316cc2a4f617dd9e49b75faf9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/pretendard/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/fonts/pretendard/default.nix b/pkgs/data/fonts/pretendard/default.nix
index bb0d2287a198..a0b848f918e5 100644
--- a/pkgs/data/fonts/pretendard/default.nix
+++ b/pkgs/data/fonts/pretendard/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 let
@@ -22,13 +23,12 @@ let
         inherit hash;
       };
 
-      installPhase = ''
-        runHook preInstall
+      outputs = [
+        "out"
+        "webfont"
+      ];
 
-        install -Dm644 public/static/*.otf -t $out/share/fonts/opentype
-
-        runHook postInstall
-      '';
+      nativeBuildInputs = [ installFonts ];
 
       meta = {
         homepage = "https://github.com/orioncactus/pretendard";
