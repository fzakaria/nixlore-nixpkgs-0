From: "George Sandeep" <illustrio7077@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overpass: use installFonts hook
Date: Sun, 06 Sep 2026 18:32:14 +0000
Message-ID: <560632.patch.393df32fa7f8@nixpkgs.nixlore.dev>
In-Reply-To: <560632@nixpkgs.nixlore.dev>
References: <560632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560632/commits/393df32fa7f8699af6b6469a77ad43fa863f6204
X-GitHub-Login: caveman210
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed formatting as per nix fmt

Update pkgs/by-name/ov/overpass/package.nix

Added suggestion from drupol's suggestion to remove unnecessary bindings.

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/by-name/ov/overpass/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ov/overpass/package.nix b/pkgs/by-name/ov/overpass/package.nix
index cb7eae774d0c..85d87b8a7a32 100644
--- a/pkgs/by-name/ov/overpass/package.nix
+++ b/pkgs/by-name/ov/overpass/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -13,14 +14,15 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-8AWT0/DELfNWXtZOejC90DbUSOtyGt9tSkcSuO7HP2o=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
-    install -Dm644 */*/*.otf -t $out/share/fonts/opentype
-    install -Dm644 */*/*.ttf -t $out/share/fonts/truetype
-    install -Dm644 *.md  -t $out/share/doc/${pname}-${version}
+  nativeBuildInputs = [ installFonts ];
 
-    runHook postInstall
+  postInstall = ''
+    install -Dm644 *.md  -t $out/share/doc/overpass-${version}
   '';
 
   meta = {
