From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ariang: add desktop integration
Date: Thu, 04 Sep 2025 09:19:06 +0000
Message-ID: <440096.patch.389b1333c168@nixpkgs.nixlore.dev>
In-Reply-To: <440096@nixpkgs.nixlore.dev>
References: <440096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440096/commits/389b1333c1688f2a3067e125de9d0b310fe3b88a
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add .desktop file with icon for seamless integration into user's environment

- Make ariang executable via terminal or nix shell
---
 pkgs/by-name/ar/ariang/package.nix | 46 ++++++++++++++++++++++++++----
 1 file changed, 41 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/ariang/package.nix b/pkgs/by-name/ar/ariang/package.nix
index 2197cba1b747..06dab7c14e24 100644
--- a/pkgs/by-name/ar/ariang/package.nix
+++ b/pkgs/by-name/ar/ariang/package.nix
@@ -2,6 +2,10 @@
   lib,
   fetchFromGitHub,
   buildNpmPackage,
+  copyDesktopItems,
+  imagemagick,
+  xdg-utils,
+  makeDesktopItem,
   nix-update-script,
 }:
 
@@ -20,22 +24,54 @@ buildNpmPackage rec {
 
   makeCacheWritable = true;
 
+  nativeBuildInputs = [
+    copyDesktopItems
+    imagemagick
+  ];
+
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/share
-    cp -r dist $out/share/ariang
+    cp -r dist $out/share/${pname}
+
+    for size in 16 24 36 48 72; do
+      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
+      magick $out/share/${pname}/tileicon.png -resize ''${size}x''${size} \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/${pname}.png
+    done
+
+    mkdir -p $out/bin
+    makeWrapper ${xdg-utils}/bin/xdg-open $out/bin/${pname} \
+      --add-flags "file://$out/share/${pname}/index.html"
 
     runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "AriaNg";
+      genericName = meta.description;
+      comment = meta.description;
+      exec = pname;
+      icon = pname;
+      terminal = false;
+      type = "Application";
+      categories = [
+        "Network"
+        "WebBrowser"
+      ];
+    })
+  ];
+
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Modern web frontend making aria2 easier to use";
     homepage = "http://ariang.mayswind.net/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ stunkymonkey ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stunkymonkey ];
+    platforms = lib.platforms.unix;
   };
 }
