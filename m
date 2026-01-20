From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: move icons to spec-compilant location
Date: Tue, 20 Jan 2026 18:51:32 +0000
Message-ID: <482031.patch.5d866572e9fb@nixpkgs.nixlore.dev>
In-Reply-To: <482031@nixpkgs.nixlore.dev>
References: <482031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482031/commits/5d866572e9fbe4d177ec53f7eaa325108df1b55f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 37fd06bb5cdd..bc84f683c235 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -29,6 +29,7 @@
   swift,
 
   mesa,
+  imagemagick,
 }:
 
 let
@@ -141,6 +142,7 @@ python3Packages.buildPythonApplication rec {
     rustPlatform.cargoSetupHook
     writableTmpDirAsHomeHook
     yarn-berry_4.yarnBerryConfigHook
+    imagemagick
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin swift;
 
@@ -269,7 +271,10 @@ python3Packages.buildPythonApplication rec {
     install -D -t $out/share/applications qt/launcher/lin/anki.desktop
     install -D -t $doc/share/doc/anki README* LICENSE*
     install -D -t $out/share/mime/packages qt/launcher/lin/anki.xml
-    install -D -t $out/share/pixmaps qt/launcher/lin/anki.{png,xpm}
+
+    mkdir -p $out/share/icons/hicolor/{32x32,128x128}/apps
+    magick qt/launcher/lin/anki.xpm $out/share/icons/hicolor/32x32/apps/anki.png
+    magick qt/launcher/lin/anki.png -resize 128x128 $out/share/icons/hicolor/128x128/apps/anki.png
     installManPage qt/launcher/lin/anki.1
 
     runHook postInstall
