From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxgw-neoxihei: use `installFonts`
Date: Mon, 07 Sep 2026 11:20:15 +0000
Message-ID: <560843.patch.96374359b96d@nixpkgs.nixlore.dev>
In-Reply-To: <560843@nixpkgs.nixlore.dev>
References: <560843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560843/commits/96374359b96d9dd1215702d6d4d4e6435c688c96
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxgw-neoxihei/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lx/lxgw-neoxihei/package.nix b/pkgs/by-name/lx/lxgw-neoxihei/package.nix
index cf33362ff46e..9a2bf9cd3a17 100644
--- a/pkgs/by-name/lx/lxgw-neoxihei/package.nix
+++ b/pkgs/by-name/lx/lxgw-neoxihei/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchurl,
   stdenvNoCC,
+  installFonts,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lxgw-neoxihei";
@@ -12,16 +13,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-vmicx0qKY+M5Nhtv08tG19SZ1aTGWaAioHUluUyXKMg=";
   };
 
-  dontUnpack = true;
+  unpackPhase = ''
+    runHook preUnpack
 
-  installPhase = ''
-    runHook preInstall
+    cp $src LXGWNeoXiHei.ttf
 
-    install -Dm644 $src $out/share/fonts/truetype/LXGWNeoXiHei.ttf
-
-    runHook postInstall
+    runHook postUnpack
   '';
 
+  nativeBuildInputs = [ installFonts ];
+
   __structuredAttrs = true;
 
   meta = {
