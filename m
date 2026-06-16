From: =?utf-8?q?C=C3=A9sar_Gonz=C3=A1lez_Gir=C3=B3n?= <ipog71@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] $out path changed to $out/bin
Date: Tue, 16 Jun 2026 16:45:23 +0000
Message-ID: <532375.patch.98d5666c679e@nixpkgs.nixlore.dev>
In-Reply-To: <532375@nixpkgs.nixlore.dev>
References: <532375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532375/commits/98d5666c679ee0f87657670ab00fc4ea92c8445a
X-GitHub-Login: Gambled23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/swipe-card/package.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix
index 0180f1a7d8be..75a818898916 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix
@@ -33,8 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
-    cp ./dist/swipe-card.js $out
+    mkdir -p $out/bin
+    cp ./dist/swipe-card.js $out/bin
 
     runHook postInstall
   '';
@@ -47,4 +47,4 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ gambled23 ];
     platforms = lib.platforms.all;
   };
-})
\ No newline at end of file
+})
