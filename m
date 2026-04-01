From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] ferrum: use installFonts hook
Date: Wed, 01 Apr 2026 19:31:36 +0000
Message-ID: <505780.patch.29e9f8761f51@nixpkgs.nixlore.dev>
In-Reply-To: <505780@nixpkgs.nixlore.dev>
References: <505780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505780/commits/29e9f8761f515145c922e717704c33313cf7386c
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/ferrum/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fe/ferrum/package.nix b/pkgs/by-name/fe/ferrum/package.nix
index 6aee48872d55..0d23d6b41240 100644
--- a/pkgs/by-name/fe/ferrum/package.nix
+++ b/pkgs/by-name/fe/ferrum/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 let
@@ -18,13 +19,7 @@ stdenvNoCC.mkDerivation {
     stripRoot = false;
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m444 -t $out/share/fonts/opentype $src/*.otf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://dotcolon.net/font/ferrum/";
