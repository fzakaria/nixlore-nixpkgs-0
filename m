From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fiddler-everywhere: 8.0.2 -> 8.2.0
Date: Thu, 08 Oct 2026 13:50:04 +0000
Message-ID: <571734.patch.61beb6e69437@nixpkgs.nixlore.dev>
In-Reply-To: <571734@nixpkgs.nixlore.dev>
References: <571734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571734/commits/61beb6e694371db65b14687b83defe2f7495a7ae
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fi/fiddler-everywhere/package.nix | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/fi/fiddler-everywhere/package.nix b/pkgs/by-name/fi/fiddler-everywhere/package.nix
index 5c3b4dd993fb..d1eeff934761 100644
--- a/pkgs/by-name/fi/fiddler-everywhere/package.nix
+++ b/pkgs/by-name/fi/fiddler-everywhere/package.nix
@@ -8,20 +8,14 @@
 
 let
   pname = "fiddler-everywhere";
-  version = "8.0.2";
+  version = "8.2.0";
 
   src = fetchurl {
     url = "https://downloads.getfiddler.com/linux/fiddler-everywhere-${version}.AppImage";
-    hash = "sha256-aT6gJJ/YygJw4tmpmOTdQA3ybqJYfWSdSMMTje49x0A=";
+    hash = "sha256-cP9DEnDUj0m3DJ71ASe3b3AH7ljUHOdw4bkQrHkey6I=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-    postExtract = ''
-      substituteInPlace $out/fiddler-everywhere.desktop \
-        --replace-fail 'Exec=AppRun' 'Exec=fiddler-everywhere'
-    '';
-  };
+  appimageContents = appimageTools.extract { inherit pname version src; };
 in
 appimageTools.wrapType2 {
   inherit pname version src;
@@ -31,11 +25,12 @@ appimageTools.wrapType2 {
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/fiddler-everywhere.desktop $out/share/applications/fiddler-everywhere.desktop
-    for i in 16 24 32 48 64 96 128 256 512 1024; do
-      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/''${i}x''${i}/apps/fiddler-everywhere.png \
-        $out/share/icons/hicolor/''${i}x''${i}/apps/fiddler-everywhere.png
-    done
+    install -m 444 -D ${appimageContents}/fiddler-everywhere.desktop \
+      $out/share/applications/fiddler-everywhere.desktop
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/256x256/apps/fiddler-everywhere.png \
+      $out/share/icons/hicolor/256x256/apps/fiddler-everywhere.png
+    substituteInPlace $out/share/applications/fiddler-everywhere.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=fiddler-everywhere'
     wrapProgram $out/bin/fiddler-everywhere --set DESKTOPINTEGRATION false
   '';
 
@@ -55,7 +50,7 @@ appimageTools.wrapType2 {
     description = "Web debugging proxy by Telerik";
     homepage = "https://www.telerik.com/fiddler/fiddler-everywhere";
     downloadPage = "https://www.telerik.com/download/fiddler-everywhere";
-    changelog = "https://www.telerik.com/support/whats-new/fiddler-everywhere/release-history";
+    changelog = "https://www.telerik.com/support/whats-new/fiddler-everywhere/release-history/fiddler-everywhere-v${version}";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ RoGreat ];
     mainProgram = "fiddler-everywhere";
