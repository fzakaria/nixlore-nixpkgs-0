From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lxgw-wenkai-tc: use installFonts
Date: Tue, 03 Mar 2026 06:59:23 +0000
Message-ID: <496109.patch.c2e49f21c2a6@nixpkgs.nixlore.dev>
In-Reply-To: <496109@nixpkgs.nixlore.dev>
References: <496109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496109/commits/c2e49f21c2a682bae53cb398b121321756437a41
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxgw-wenkai-tc/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/lx/lxgw-wenkai-tc/package.nix b/pkgs/by-name/lx/lxgw-wenkai-tc/package.nix
index c13bd716be93..07619db5a043 100644
--- a/pkgs/by-name/lx/lxgw-wenkai-tc/package.nix
+++ b/pkgs/by-name/lx/lxgw-wenkai-tc/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   fetchurl,
   lib,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -12,14 +13,7 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-secUl91sR6AgHD1ac96ka4BtaMjdQYUPnzVM7jgv5n4=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    mv *.ttf $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://github.com/lxgw/LxgwWenKaiTC";
