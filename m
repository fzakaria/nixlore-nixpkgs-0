From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] johnny: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 21:39:05 +0000
Message-ID: <495979.patch.1e0da22114f4@nixpkgs.nixlore.dev>
In-Reply-To: <495979@nixpkgs.nixlore.dev>
References: <495979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495979/commits/1e0da22114f471172db1e65688a1aa1ce800bf28
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/johnny/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/johnny/package.nix b/pkgs/by-name/jo/johnny/package.nix
index e70c774e2152..bdf97c42c2e4 100644
--- a/pkgs/by-name/jo/johnny/package.nix
+++ b/pkgs/by-name/jo/johnny/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   qt5,
   john,
+  imagemagick,
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
@@ -29,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
     qt5.wrapQtAppsHook
     qt5.qmake
+    imagemagick
   ];
 
   installPhase = ''
@@ -37,7 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ john ]}
     install -D README $out/share/doc/johnny/README
     install -D LICENSE $out/share/licenses/johnny/LICENSE
-    install -D resources/icons/johnny_128.png $out/share/pixmaps/johnny.png
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+    magick resources/icons/johnny.png -resize 512x512 $out/share/icons/hicolor/512x512/apps/johnny.png
+    install -D resources/icons/johnny_128.png $out/share/icons/hicolor/128x128/apps/johnny.png
     runHook postInstall
   '';
 
