From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/93] ariang: remove superflous usage of pname
Date: Tue, 05 May 2026 18:03:58 +0000
Message-ID: <516961.patch.68bb002d1e7b@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/68bb002d1e7b4267b6a1f684adc2cde69fd86a78
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ariang/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/ariang/package.nix b/pkgs/by-name/ar/ariang/package.nix
index 45ec0b597869..8346359e53f4 100644
--- a/pkgs/by-name/ar/ariang/package.nix
+++ b/pkgs/by-name/ar/ariang/package.nix
@@ -32,17 +32,17 @@ buildNpmPackage rec {
     runHook preInstall
 
     mkdir -p $out/share
-    cp -r dist $out/share/${pname}
+    cp -r dist $out/share/ariang
 
     for size in 16 24 36 48 72; do
       mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
-      magick $out/share/${pname}/tileicon.png -resize ''${size}x''${size} \
-        $out/share/icons/hicolor/''${size}x''${size}/apps/${pname}.png
+      magick $out/share/ariang/tileicon.png -resize ''${size}x''${size} \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/ariang.png
     done
 
     mkdir -p $out/bin
-    makeWrapper ${xdg-utils}/bin/xdg-open $out/bin/${pname} \
-      --add-flags "file://$out/share/${pname}/index.html"
+    makeWrapper ${xdg-utils}/bin/xdg-open $out/bin/ariang \
+      --add-flags "file://$out/share/ariang/index.html"
 
     runHook postInstall
   '';
