From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trackma: move icon to spec-compliant location
Date: Thu, 19 Feb 2026 01:08:55 +0000
Message-ID: <491939.patch.d66acff2fbdd@nixpkgs.nixlore.dev>
In-Reply-To: <491939@nixpkgs.nixlore.dev>
References: <491939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491939/commits/d66acff2fbdd15805663856a053896fda1aa99c3
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trackma/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trackma/package.nix b/pkgs/by-name/tr/trackma/package.nix
index a9f97259e755..87417d91dd16 100644
--- a/pkgs/by-name/tr/trackma/package.nix
+++ b/pkgs/by-name/tr/trackma/package.nix
@@ -10,6 +10,7 @@
   qt5,
   makeDesktopItem,
   copyDesktopItems,
+  imagemagick,
   withCurses ? false,
   withGTK ? false,
   withQT ? false,
@@ -46,6 +47,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   nativeBuildInputs = [
     copyDesktopItems
     python3.pkgs.poetry-core
+    imagemagick
   ]
   ++ lib.optionals withGTK [
     wrapGAppsHook3
@@ -94,7 +96,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     );
 
   postInstall = ''
-    install -Dvm444 $src/trackma/data/icon.png $out/share/pixmaps/trackma.png
+    mkdir -p $out/share/icons/hicolor/64x64/apps
+    magick $src/trackma/data/icon.png -resize 64x64! $out/share/icons/hicolor/64x64/apps/trackma.png
   '';
 
   doCheck = false;
