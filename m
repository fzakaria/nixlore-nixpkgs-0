From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: migrate trivial appimageTools-based packages to finalAttrs
Date: Sat, 24 Oct 2026 19:06:40 +0000
Message-ID: <578434.patch.84378007406d@nixpkgs.nixlore.dev>
In-Reply-To: <578434@nixpkgs.nixlore.dev>
References: <578434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578434/commits/84378007406dc6033d68c6deb46fc3f8154d5cb5
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi:openai-codex/gpt-6-luna
---
 pkgs/by-name/al/altus/package.nix             | 22 +++++-----------
 pkgs/by-name/ar/arduino-ide/package.nix       | 18 +++++--------
 pkgs/by-name/ar/artisan/package.nix           | 20 +++++---------
 .../ar/artix-games-launcher/package.nix       | 14 +++-------
 .../be/betterdiscord-installer/package.nix    | 16 ++++--------
 pkgs/by-name/bo/bootstrap-studio/package.nix  | 16 +++++-------
 pkgs/by-name/ch/chrysalis/package.nix         | 16 +++++-------
 pkgs/by-name/co/codux/package.nix             | 17 ++++--------
 pkgs/by-name/co/cozy-drive/package.nix        | 17 +++++-------
 pkgs/by-name/ev/everdo/package.nix            | 16 ++++--------
 .../by-name/fi/fiddler-everywhere/package.nix | 18 +++++--------
 pkgs/by-name/fi/firefly-desktop/package.nix   | 15 ++++-------
 pkgs/by-name/fl/fluent-reader/package.nix     | 24 +++++++----------
 pkgs/by-name/ir/irccloud/package.nix          | 21 +++++----------
 pkgs/by-name/jb/jbrowse/package.nix           | 18 ++++---------
 pkgs/by-name/la/labymod-launcher/package.nix  | 16 ++++--------
 pkgs/by-name/li/listen1/package.nix           | 16 +++++-------
 pkgs/by-name/lm/lmath/package.nix             | 17 ++++--------
 .../ma/mathpix-snipping-tool/package.nix      | 18 +++++--------
 pkgs/by-name/mo/mobilecoin-wallet/package.nix | 25 +++++++-----------
 pkgs/by-name/mo/mockoon/package.nix           | 25 ++++++------------
 pkgs/by-name/mo/molotov/package.nix           | 21 +++++++--------
 pkgs/by-name/mo/motrix/package.nix            | 22 +++++-----------
 .../no/notion-app-enhanced/package.nix        | 20 +++++---------
 .../package.nix                               | 21 +++++----------
 pkgs/by-name/nr/nrfconnect/package.nix        | 21 +++++----------
 pkgs/by-name/nu/nuclear/package.nix           | 20 +++++---------
 pkgs/by-name/pl/plexamp/package.nix           | 24 ++++++-----------
 pkgs/by-name/pr/protonup-qt/package.nix       | 18 +++++--------
 pkgs/by-name/ra/raven-reader/package.nix      | 21 ++++++---------
 pkgs/by-name/re/requestly/package.nix         | 16 ++++--------
 pkgs/by-name/si/simplenote/package.nix        | 26 +++++++------------
 pkgs/by-name/st/steam-art-manager/package.nix | 16 +++++-------
 pkgs/by-name/vi/via/package.nix               | 18 +++++--------
 pkgs/by-name/zo/zoho-mail-desktop/package.nix | 21 +++++----------
 35 files changed, 225 insertions(+), 445 deletions(-)

diff --git a/pkgs/by-name/al/altus/package.nix b/pkgs/by-name/al/altus/package.nix
index 9736ca9dbba7..fcad950527c9 100644
--- a/pkgs/by-name/al/altus/package.nix
+++ b/pkgs/by-name/al/altus/package.nix
@@ -5,28 +5,20 @@
   makeWrapper,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "altus";
   version = "5.8.1";
-
   src = fetchurl {
-    name = "altus-${version}.AppImage";
-    url = "https://github.com/amanharwara/altus/releases/download/${version}/Altus-${version}.AppImage";
+    name = "altus-${finalAttrs.version}.AppImage";
+    url = "https://github.com/amanharwara/altus/releases/download/${finalAttrs.version}/Altus-${finalAttrs.version}.AppImage";
     hash = "sha256-FSyXs9thTQ5T5bvCfg/+QXBZMIOyoijAw0dUsvLRGH8=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    install -Dm 644 ${appimageContents}/Altus.desktop -t $out/share/applications
-    install -Dm 644 ${appimageContents}/Altus.png -t $out/share/icons/hicolor/256x256/apps
+    install -Dm 644 ${finalAttrs.contents}/Altus.desktop -t $out/share/applications
+    install -Dm 644 ${finalAttrs.contents}/Altus.png -t $out/share/icons/hicolor/256x256/apps
     substituteInPlace $out/share/applications/Altus.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=altus'
     wrapProgram "$out/bin/altus" \
@@ -36,9 +28,9 @@ appimageTools.wrapType2 {
   meta = {
     description = "Client for WhatsApp Web with themes, notifications and multiple accounts support";
     homepage = "https://github.com/amanharwara/altus";
-    changelog = "https://github.com/amanharwara/altus/releases/tag/v${version}";
+    changelog = "https://github.com/amanharwara/altus/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ johnrtitor ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
index 5c75d5d4a640..8494a6b2d2ab 100644
--- a/pkgs/by-name/ar/arduino-ide/package.nix
+++ b/pkgs/by-name/ar/arduino-ide/package.nix
@@ -5,23 +5,17 @@
   python3,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "arduino-ide";
   version = "2.3.10";
-
   src = fetchurl {
-    url = "https://github.com/arduino/arduino-ide/releases/download/${version}/arduino-ide_${version}_Linux_64bit.AppImage";
+    url = "https://github.com/arduino/arduino-ide/releases/download/${finalAttrs.version}/arduino-ide_${finalAttrs.version}_Linux_64bit.AppImage";
     hash = "sha256-echZChdEwiDXLL7Q6pHG4qf0WUKSaZsvszZOvXE81WY=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/arduino-ide.desktop -t $out/share/applications/
-    install -Dm444 ${appimageContents}/arduino-ide.png -t $out/share/icons/hicolor/512x512/apps
+    install -Dm444 ${finalAttrs.contents}/arduino-ide.desktop -t $out/share/applications/
+    install -Dm444 ${finalAttrs.contents}/arduino-ide.png -t $out/share/icons/hicolor/512x512/apps
     substituteInPlace $out/share/applications/arduino-ide.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=arduino-ide %U'
   '';
 
@@ -35,10 +29,10 @@ appimageTools.wrapType2 {
   meta = {
     description = "Open-source electronics prototyping platform";
     homepage = "https://www.arduino.cc/en/software";
-    changelog = "https://github.com/arduino/arduino-ide/releases/tag/${version}";
+    changelog = "https://github.com/arduino/arduino-ide/releases/tag/${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
     mainProgram = "arduino-ide";
     maintainers = with lib.maintainers; [ clerie ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
index e5186f9afc12..548a0393b39b 100644
--- a/pkgs/by-name/ar/artisan/package.nix
+++ b/pkgs/by-name/ar/artisan/package.nix
@@ -4,25 +4,17 @@
   fetchurl,
   nix-update-script,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "artisan";
   version = "4.2.0";
-
   src = fetchurl {
-    url = "https://github.com/artisan-roaster-scope/artisan/releases/download/v${version}/${pname}-linux-${version}.AppImage";
+    url = "https://github.com/artisan-roaster-scope/artisan/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-linux-${finalAttrs.version}.AppImage";
     hash = "sha256-4vhdx97Y8ntj4HU2T/pHq/ZgioeY0yi+ydVcDFrHRrQ=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/org.artisan_scope.artisan.desktop $out/share/applications/org.artisan_scope.artisan.desktop
-    install -m 444 -D ${appimageContents}/artisan.png $out/share/applications/artisan.png
+    install -m 444 -D ${finalAttrs.contents}/org.artisan_scope.artisan.desktop $out/share/applications/org.artisan_scope.artisan.desktop
+    install -m 444 -D ${finalAttrs.contents}/artisan.png $out/share/applications/artisan.png
   '';
 
   passthru.updateScript = nix-update-script {
@@ -32,7 +24,7 @@ appimageTools.wrapType2 {
   meta = {
     description = "Visual scope for coffee roasters";
     homepage = "https://artisan-scope.org/";
-    changelog = "https://github.com/artisan-roaster-scope/artisan/releases/tag/v${version}";
+    changelog = "https://github.com/artisan-roaster-scope/artisan/releases/tag/v${finalAttrs.version}";
     downloadPage = "https://github.com/artisan-roaster-scope/artisan/releases";
     license = lib.licenses.gpl3Only;
     mainProgram = "artisan";
@@ -40,4 +32,4 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [ bohreromir ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/ar/artix-games-launcher/package.nix b/pkgs/by-name/ar/artix-games-launcher/package.nix
index 08469ca6f0a4..ad32361d987d 100644
--- a/pkgs/by-name/ar/artix-games-launcher/package.nix
+++ b/pkgs/by-name/ar/artix-games-launcher/package.nix
@@ -4,24 +4,18 @@
   fetchurl,
   lib,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "artix-games-launcher";
   version = "2.20";
   src = fetchurl {
     url = "https://web.archive.org/web/20250924101414/https://launch.artix.com/latest/Artix_Games_Launcher-x86_64.AppImage";
     hash = "sha256-8eVXOm5g92wErWa6lbTXrCL04MWYlObjonHJk+oUI3E=";
   };
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraInstallCommands = ''
     mkdir -p $out/share/applications
-    install -m 444 -D ${appimageContents}/ArtixGamesLauncher.desktop $out/share/applications/ArtixGamesLauncher.desktop
-    install -m 444 -D ${appimageContents}/ArtixLogo.png $out/share/icons/ArtixLogo.png
+    install -m 444 -D ${finalAttrs.contents}/ArtixGamesLauncher.desktop $out/share/applications/ArtixGamesLauncher.desktop
+    install -m 444 -D ${finalAttrs.contents}/ArtixLogo.png $out/share/icons/ArtixLogo.png
     substituteInPlace $out/share/applications/ArtixGamesLauncher.desktop --replace-fail 'Exec=ArtixGameLauncher %u' 'Exec=artix-games-launcher %u'
   '';
 
@@ -33,4 +27,4 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [ jtliang24 ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/be/betterdiscord-installer/package.nix b/pkgs/by-name/be/betterdiscord-installer/package.nix
index 72137a628372..011f1e3e1202 100644
--- a/pkgs/by-name/be/betterdiscord-installer/package.nix
+++ b/pkgs/by-name/be/betterdiscord-installer/package.nix
@@ -4,25 +4,19 @@
   fetchurl,
   nix-update-script,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "betterdiscord-installer";
   version = "1.3.0";
-
   src = fetchurl {
-    url = "https://github.com/BetterDiscord/Installer/releases/download/v${version}/Betterdiscord-Linux.AppImage";
+    url = "https://github.com/BetterDiscord/Installer/releases/download/v${finalAttrs.version}/Betterdiscord-Linux.AppImage";
     hash = "sha256-In5J6TWoJsFODDwMXd1lMg3341IZJD2OJebVtgISxP0=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/betterdiscord-installer.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/betterdiscord-installer.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/betterdiscord-installer.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=betterdiscord-installer'
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -36,4 +30,4 @@ appimageTools.wrapType2 {
     mainProgram = "betterdiscord-installer";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
diff --git a/pkgs/by-name/bo/bootstrap-studio/package.nix b/pkgs/by-name/bo/bootstrap-studio/package.nix
index 1309ec81b352..0b65ffbd82d3 100644
--- a/pkgs/by-name/bo/bootstrap-studio/package.nix
+++ b/pkgs/by-name/bo/bootstrap-studio/package.nix
@@ -4,25 +4,21 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "bootstrap-studio";
   version = "8.0.1";
   src = fetchurl {
-    url = "https://releases.bootstrapstudio.io/${version}/Bootstrap%20Studio.AppImage";
+    url = "https://releases.bootstrapstudio.io/${finalAttrs.version}/Bootstrap%20Studio.AppImage";
     sha256 = "sha256-uVeD6g3A9ITKkBp3AxTPUM3nyhCbW79gPVTU7bIDmhs=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/bstudio.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/bstudio.desktop -t $out/share/applications
 
     substituteInPlace $out/share/applications/bstudio.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
 
-    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/0x0/apps/bstudio.png \
+    install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/0x0/apps/bstudio.png \
       $out/share/icons/hicolor/512x512/apps/bstudio.png
   '';
 
@@ -33,4 +29,4 @@ appimageTools.wrapType2 {
     maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/ch/chrysalis/package.nix b/pkgs/by-name/ch/chrysalis/package.nix
index 323369883d9d..831dcb3b50fb 100644
--- a/pkgs/by-name/ch/chrysalis/package.nix
+++ b/pkgs/by-name/ch/chrysalis/package.nix
@@ -4,17 +4,13 @@
   fetchurl,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "chrysalis";
   version = "0.13.3";
   src = fetchurl {
-    url = "https://github.com/keyboardio/chrysalis/releases/download/v${version}/chrysalis-${version}-x64.AppImage";
+    url = "https://github.com/keyboardio/chrysalis/releases/download/v${finalAttrs.version}/chrysalis-${finalAttrs.version}-x64.AppImage";
     hash = "sha512-F6Y87rgIclj1OA3gVX/gqqp9AvXKQlBXrbqk/26F1KHPF9NzHJgVmeszSo3Nhb6xg4CzWmzkqc8IW2H/Bg57kw==";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraPkgs = pkgs: [ pkgs.glib ];
 
@@ -24,17 +20,17 @@ appimageTools.wrapType2 {
 
   extraInstallCommands = ''
     install -m 444 \
-      -D ${appimageContents}/usr/lib/chrysalis/resources/static/udev/60-kaleidoscope.rules \
+      -D ${finalAttrs.contents}/usr/lib/chrysalis/resources/static/udev/60-kaleidoscope.rules \
       -t $out/lib/udev/rules.d
 
     install -m 444 \
-        -D ${appimageContents}/Chrysalis.desktop \
+        -D ${finalAttrs.contents}/Chrysalis.desktop \
         -t $out/share/applications
     substituteInPlace \
         $out/share/applications/Chrysalis.desktop \
         --replace-fail 'Exec=Chrysalis' 'Exec=chrysalis'
 
-    cp -r ${appimageContents}/usr/share $out/share
+    cp -r ${finalAttrs.contents}/usr/share $out/share
   '';
 
   passthru.updateScript = ./update.sh;
@@ -52,4 +48,4 @@ appimageTools.wrapType2 {
     mainProgram = "chrysalis";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
diff --git a/pkgs/by-name/co/codux/package.nix b/pkgs/by-name/co/codux/package.nix
index e41c7702ad85..7443b1c60505 100644
--- a/pkgs/by-name/co/codux/package.nix
+++ b/pkgs/by-name/co/codux/package.nix
@@ -4,24 +4,17 @@
   fetchurl,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "codux";
   version = "15.42.0";
-
   src = fetchurl {
-    url = "https://github.com/wixplosives/codux-versions/releases/download/${version}/Codux-${version}.x86_64.AppImage";
+    url = "https://github.com/wixplosives/codux-versions/releases/download/${finalAttrs.version}/Codux-${finalAttrs.version}.x86_64.AppImage";
     hash = "sha256-rD0yXZAEUcPtxWlWuZD77gjw6JlcUvBsaDYGj+NgLss=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/codux.desktop -t $out/share/applications
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    install -m 444 -D ${finalAttrs.contents}/codux.desktop -t $out/share/applications
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
     substituteInPlace $out/share/applications/codux.desktop  --replace 'Exec=AppRun' 'Exec=codux'
   '';
 
@@ -35,4 +28,4 @@ appimageTools.wrapType2 {
     ];
     mainProgram = "codux";
   };
-}
+})
diff --git a/pkgs/by-name/co/cozy-drive/package.nix b/pkgs/by-name/co/cozy-drive/package.nix
index 5a52e741b8f6..082f26ccae3a 100644
--- a/pkgs/by-name/co/cozy-drive/package.nix
+++ b/pkgs/by-name/co/cozy-drive/package.nix
@@ -4,24 +4,19 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "cozydrive";
   version = "3.42.0";
-
   src = fetchurl {
-    url = "https://github.com/cozy-labs/cozy-desktop/releases/download/v${version}/Cozy-Drive-${version}-x86_64.AppImage";
+    url = "https://github.com/cozy-labs/cozy-desktop/releases/download/v${finalAttrs.version}/Cozy-Drive-${finalAttrs.version}-x86_64.AppImage";
     sha256 = "sha256-1MsRxLp+IZAoj9yqo5n0N1kfRYmYR2tjIjnlbRPrKH4=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
 
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/cozydrive.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/cozydrive.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/cozydrive.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
   '';
 
   meta = {
@@ -32,4 +27,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     mainProgram = "cozydrive";
   };
-}
+})
diff --git a/pkgs/by-name/ev/everdo/package.nix b/pkgs/by-name/ev/everdo/package.nix
index 002306b5f3da..d3d645cf6388 100644
--- a/pkgs/by-name/ev/everdo/package.nix
+++ b/pkgs/by-name/ev/everdo/package.nix
@@ -3,25 +3,19 @@
   lib,
   fetchurl,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "everdo";
   version = "1.11.9";
-
   src = fetchurl {
-    url = "https://downloads.everdo.net/electron/Everdo-${version}.AppImage";
+    url = "https://downloads.everdo.net/electron/Everdo-${finalAttrs.version}.AppImage";
     hash = "sha256-67b0gSoVcCIfkFRUL3afgB6eYj5YEuvDTtQgTIwV9S0=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/everdo.desktop -t $out/share/applications
+    install -Dm444 ${finalAttrs.contents}/everdo.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/everdo.desktop \
       --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=everdo %u'
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
   '';
 
   meta = {
@@ -32,4 +26,4 @@ appimageTools.wrapType2 {
     mainProgram = "everdo";
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/fi/fiddler-everywhere/package.nix b/pkgs/by-name/fi/fiddler-everywhere/package.nix
index d1eeff934761..3e41046ddaee 100644
--- a/pkgs/by-name/fi/fiddler-everywhere/package.nix
+++ b/pkgs/by-name/fi/fiddler-everywhere/package.nix
@@ -6,28 +6,22 @@
   writeScript,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "fiddler-everywhere";
   version = "8.2.0";
-
   src = fetchurl {
-    url = "https://downloads.getfiddler.com/linux/fiddler-everywhere-${version}.AppImage";
+    url = "https://downloads.getfiddler.com/linux/fiddler-everywhere-${finalAttrs.version}.AppImage";
     hash = "sha256-cP9DEnDUj0m3DJ71ASe3b3AH7ljUHOdw4bkQrHkey6I=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraPkgs = pkgs: [ pkgs.icu ];
 
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/fiddler-everywhere.desktop \
+    install -m 444 -D ${finalAttrs.contents}/fiddler-everywhere.desktop \
       $out/share/applications/fiddler-everywhere.desktop
-    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/256x256/apps/fiddler-everywhere.png \
+    install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/256x256/apps/fiddler-everywhere.png \
       $out/share/icons/hicolor/256x256/apps/fiddler-everywhere.png
     substituteInPlace $out/share/applications/fiddler-everywhere.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=fiddler-everywhere'
@@ -50,10 +44,10 @@ appimageTools.wrapType2 {
     description = "Web debugging proxy by Telerik";
     homepage = "https://www.telerik.com/fiddler/fiddler-everywhere";
     downloadPage = "https://www.telerik.com/download/fiddler-everywhere";
-    changelog = "https://www.telerik.com/support/whats-new/fiddler-everywhere/release-history/fiddler-everywhere-v${version}";
+    changelog = "https://www.telerik.com/support/whats-new/fiddler-everywhere/release-history/fiddler-everywhere-v${finalAttrs.version}";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ RoGreat ];
     mainProgram = "fiddler-everywhere";
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/fi/firefly-desktop/package.nix b/pkgs/by-name/fi/firefly-desktop/package.nix
index 0509587fa163..0d68af65eae6 100644
--- a/pkgs/by-name/fi/firefly-desktop/package.nix
+++ b/pkgs/by-name/fi/firefly-desktop/package.nix
@@ -4,27 +4,22 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "firefly-desktop";
   version = "2.1.8";
   src = fetchurl {
-    url = "https://github.com/iotaledger/firefly/releases/download/desktop-${version}/firefly-desktop-${version}.AppImage";
+    url = "https://github.com/iotaledger/firefly/releases/download/desktop-${finalAttrs.version}/firefly-desktop-${finalAttrs.version}.AppImage";
     sha256 = "sha256-MATMl5eEIauDQpz8/wqIzD7IugPVZ2HJAWCbDM4n+hA=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraPkgs = pkgs: [ pkgs.libsecret ];
 
   extraInstallCommands = ''
-    install -D ${appimageContents}/desktop.desktop $out/share/applications/firefly-desktop.desktop
+    install -D ${finalAttrs.contents}/desktop.desktop $out/share/applications/firefly-desktop.desktop
     substituteInPlace $out/share/applications/firefly-desktop.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=firefly-desktop' \
       --replace-fail 'Icon=desktop' 'Icon=firefly-desktop'
-    install -D ${appimageContents}/desktop.png $out/share/icons/firefly-desktop.png
+    install -D ${finalAttrs.contents}/desktop.png $out/share/icons/firefly-desktop.png
   '';
 
   meta = {
@@ -35,4 +30,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     mainProgram = "firefly-desktop";
   };
-}
+})
diff --git a/pkgs/by-name/fl/fluent-reader/package.nix b/pkgs/by-name/fl/fluent-reader/package.nix
index 7e5c640baf60..44861f21bc78 100644
--- a/pkgs/by-name/fl/fluent-reader/package.nix
+++ b/pkgs/by-name/fl/fluent-reader/package.nix
@@ -4,28 +4,22 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "fluent-reader";
   version = "1.3.0";
-
   src = fetchurl {
-    url = "https://github.com/yang991178/fluent-reader/releases/download/v${version}/Fluent.Reader.${version}.AppImage";
+    url = "https://github.com/yang991178/fluent-reader/releases/download/v${finalAttrs.version}/Fluent.Reader.${finalAttrs.version}.AppImage";
     hash = "sha256-glpe0zEpZ9+tcUSK2BI+AWAwcdt2RNQYnSDbGQV20eQ=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    mkdir -p $out/share/${pname}
-    cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
-    install -Dm 444 ${appimageContents}/${pname}.desktop -t $out/share/applications
-    cp -a ${appimageContents}/usr/share/icons $out/share/
+    mkdir -p $out/share/${finalAttrs.pname}
+    cp -a ${finalAttrs.contents}/{locales,resources} $out/share/${finalAttrs.pname}
+    install -Dm 444 ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
+    cp -a ${finalAttrs.contents}/usr/share/icons $out/share/
 
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
   '';
 
   meta = {
@@ -36,4 +30,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ zendo ];
   };
-}
+})
diff --git a/pkgs/by-name/ir/irccloud/package.nix b/pkgs/by-name/ir/irccloud/package.nix
index 515728692942..e35bc3f75faf 100644
--- a/pkgs/by-name/ir/irccloud/package.nix
+++ b/pkgs/by-name/ir/irccloud/package.nix
@@ -4,31 +4,22 @@
   lib,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "irccloud";
   version = "0.16.0";
-
   src = fetchurl {
-    url = "https://github.com/irccloud/irccloud-desktop/releases/download/v${version}/IRCCloud-${version}-linux-x86_64.AppImage";
+    url = "https://github.com/irccloud/irccloud-desktop/releases/download/v${finalAttrs.version}/IRCCloud-${finalAttrs.version}-linux-x86_64.AppImage";
     sha256 = "sha256-/hMPvYdnVB1XjKgU2v47HnVvW4+uC3rhRjbucqin4iI=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraPkgs = pkgs: [ pkgs.at-spi2-core ];
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/irccloud.desktop $out/share/applications/irccloud.desktop
-    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/irccloud.png \
+    install -m 444 -D ${finalAttrs.contents}/irccloud.desktop $out/share/applications/irccloud.desktop
+    install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/512x512/apps/irccloud.png \
       $out/share/icons/hicolor/512x512/apps/irccloud.png
     substituteInPlace $out/share/applications/irccloud.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
   '';
 
   meta = {
@@ -39,4 +30,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ lightbulbjim ];
   };
-}
+})
diff --git a/pkgs/by-name/jb/jbrowse/package.nix b/pkgs/by-name/jb/jbrowse/package.nix
index cc4c0fc76c7a..004929ed6bf6 100644
--- a/pkgs/by-name/jb/jbrowse/package.nix
+++ b/pkgs/by-name/jb/jbrowse/package.nix
@@ -4,28 +4,20 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "jbrowse";
   version = "4.3.0";
-
   src = fetchurl {
-    url = "https://github.com/GMOD/jbrowse-components/releases/download/v${version}/jbrowse-desktop-v${version}-linux.AppImage";
+    url = "https://github.com/GMOD/jbrowse-components/releases/download/v${finalAttrs.version}/jbrowse-desktop-v${finalAttrs.version}-linux.AppImage";
     sha256 = "sha256-8d/nF2e92BLYzlw7MfLon+dWZnwnoIFCLy+gTGA1E14=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
   unshareIpc = false;
 
   extraInstallCommands = ''
     mv $out/bin/jbrowse $out/bin/jbrowse-desktop
-    install -m 444 -D ${appimageContents}/jbrowse-desktop.desktop $out/share/applications/jbrowse-desktop.desktop
-    install -m 444 -D ${appimageContents}/jbrowse-desktop.png \
+    install -m 444 -D ${finalAttrs.contents}/jbrowse-desktop.desktop $out/share/applications/jbrowse-desktop.desktop
+    install -m 444 -D ${finalAttrs.contents}/jbrowse-desktop.png \
        $out/share/icons/hicolor/512x512/apps/jbrowse-desktop.png
     substituteInPlace $out/share/applications/jbrowse-desktop.desktop \
       --replace 'Exec=AppRun --no-sandbox' 'Exec=jbrowse-desktop'
@@ -39,4 +31,4 @@ appimageTools.wrapType2 {
     maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/la/labymod-launcher/package.nix b/pkgs/by-name/la/labymod-launcher/package.nix
index c7932b4f03fe..c682d0b4cb3a 100644
--- a/pkgs/by-name/la/labymod-launcher/package.nix
+++ b/pkgs/by-name/la/labymod-launcher/package.nix
@@ -4,24 +4,18 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "labymod-launcher";
   version = "3.0.14";
-
   src = fetchurl {
     name = "labymod-launcher";
-    url = "https://releases.r2.labymod.net/launcher/linux/x64/LabyMod%20Launcher-${version}.AppImage";
+    url = "https://releases.r2.labymod.net/launcher/linux/x64/LabyMod%20Launcher-${finalAttrs.version}.AppImage";
     hash = "sha256-+NEO4Z8/g54o11YtCFzvNTWHcOTDZyBAQvEcpNg9/Nw=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/labymodlauncher.desktop $out/share/applications/labymod-launcher.desktop
-    install -Dm444 ${appimageContents}/resources/icons/icon.png $out/share/icons/hicolor/512x512/apps/labymod-launcher.png
+    install -Dm444 ${finalAttrs.contents}/labymodlauncher.desktop $out/share/applications/labymod-launcher.desktop
+    install -Dm444 ${finalAttrs.contents}/resources/icons/icon.png $out/share/icons/hicolor/512x512/apps/labymod-launcher.png
     substituteInPlace $out/share/applications/labymod-launcher.desktop \
       --replace-fail 'Exec=labymodlauncher' 'Exec=labymod-launcher' \
       --replace-fail 'Icon=labymodlauncher' 'Icon=labymod-launcher'
@@ -35,4 +29,4 @@ appimageTools.wrapType2 {
     mainProgram = "labymod-launcher";
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/li/listen1/package.nix b/pkgs/by-name/li/listen1/package.nix
index 29998b51e474..31ab8864813f 100644
--- a/pkgs/by-name/li/listen1/package.nix
+++ b/pkgs/by-name/li/listen1/package.nix
@@ -4,23 +4,19 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "listen1";
   version = "2.33.0";
   src = fetchurl {
-    url = "https://github.com/listen1/listen1_desktop/releases/download/v${version}/listen1_${version}_linux_x86_64.AppImage";
+    url = "https://github.com/listen1/listen1_desktop/releases/download/v${finalAttrs.version}/listen1_${finalAttrs.version}_linux_x86_64.AppImage";
     hash = "sha256-RMpusz9bNrHpN23HrncjteiIGkLJgsP7FS2t7zD1Ud0=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/listen1.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/listen1.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/listen1.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/listen1.png \
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
+    install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/512x512/apps/listen1.png \
       $out/share/icons/hicolor/512x512/apps/listen1.png
   '';
 
@@ -33,4 +29,4 @@ appimageTools.wrapType2 {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "listen1";
   };
-}
+})
diff --git a/pkgs/by-name/lm/lmath/package.nix b/pkgs/by-name/lm/lmath/package.nix
index b74228ed693f..7cd50f4900e6 100644
--- a/pkgs/by-name/lm/lmath/package.nix
+++ b/pkgs/by-name/lm/lmath/package.nix
@@ -5,29 +5,22 @@
   appimageTools,
   makeBinaryWrapper,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "lmath";
   version = "1.11.2";
   src = fetchurl {
-    url = "https://github.com/lehtoroni/lmath-issues/releases/download/v${version}/LMath_Linux_r${version}-release.AppImage";
+    url = "https://github.com/lehtoroni/lmath-issues/releases/download/v${finalAttrs.version}/LMath_Linux_r${finalAttrs.version}-release.AppImage";
     hash = "sha256-NHfNnBYxKXRk4IQonQTjYtIIk3apZs45BbWGIvLfl3w=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   nativeBuildInputs = [
     makeBinaryWrapper
   ];
 
   # '--skip-updated-bundle-check' stops automatic updates from breaking the package
   extraInstallCommands = ''
-    install -Dm 444 ${appimageContents}/lmath.desktop $out/share/applications/lmath.desktop
-    install -Dm 444 ${appimageContents}/lmath.png $out/share/icons/hicolor/512x512/apps/lmath.png
+    install -Dm 444 ${finalAttrs.contents}/lmath.desktop $out/share/applications/lmath.desktop
+    install -Dm 444 ${finalAttrs.contents}/lmath.png $out/share/icons/hicolor/512x512/apps/lmath.png
 
     wrapProgram $out/bin/lmath \
       --add-flags "--no-update-check"
@@ -46,4 +39,4 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [ langsjo ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/ma/mathpix-snipping-tool/package.nix b/pkgs/by-name/ma/mathpix-snipping-tool/package.nix
index 8720b46e2dd4..d63e4c33227f 100644
--- a/pkgs/by-name/ma/mathpix-snipping-tool/package.nix
+++ b/pkgs/by-name/ma/mathpix-snipping-tool/package.nix
@@ -4,28 +4,22 @@
   fetchurl,
   makeWrapper,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "mathpix-snipping-tool";
   version = "03.00.0138";
-
   src = fetchurl {
-    url = "https://download.mathpix.com/linux/Mathpix_Snipping_Tool-x86_64.v${version}.AppImage";
+    url = "https://download.mathpix.com/linux/Mathpix_Snipping_Tool-x86_64.v${finalAttrs.version}.AppImage";
     sha256 = "sha256-29iLdrWxqLL7uRfHae8Mq+w9yaGtM9Y5vRLzYESgzBs=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
 
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
 
-    wrapProgram $out/bin/${pname} --set QT_QPA_PLATFORM xcb
+    wrapProgram $out/bin/${finalAttrs.pname} --set QT_QPA_PLATFORM xcb
   '';
 
   meta = {
@@ -39,4 +33,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     mainProgram = "mathpix-snipping-tool";
   };
-}
+})
diff --git a/pkgs/by-name/mo/mobilecoin-wallet/package.nix b/pkgs/by-name/mo/mobilecoin-wallet/package.nix
index b6e5f17f9a6e..1110e27cb20e 100644
--- a/pkgs/by-name/mo/mobilecoin-wallet/package.nix
+++ b/pkgs/by-name/mo/mobilecoin-wallet/package.nix
@@ -4,31 +4,26 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "mobilecoin-wallet";
   version = "1.9.2";
   src = fetchurl {
-    url = "https://github.com/mobilecoinofficial/desktop-wallet/releases/download/v${version}/MobileCoin.Wallet-${version}.AppImage";
+    url = "https://github.com/mobilecoinofficial/desktop-wallet/releases/download/v${finalAttrs.version}/MobileCoin.Wallet-${finalAttrs.version}.AppImage";
     hash = "sha256-JfG+eHsPFXZKi9Vjbw7CPvhmeMvfPWSDS65Ey4Lb8iQ=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraPkgs = pkgs: [ pkgs.libsecret ];
 
   extraInstallCommands = ''
-    mkdir -p $out/share/${pname}
-    cp -a ${appimageContents}/locales $out/share/${pname}
-    cp -a ${appimageContents}/resources $out/share/${pname}
-    cp -a ${appimageContents}/usr/share/icons $out/share/
+    mkdir -p $out/share/${finalAttrs.pname}
+    cp -a ${finalAttrs.contents}/locales $out/share/${finalAttrs.pname}
+    cp -a ${finalAttrs.contents}/resources $out/share/${finalAttrs.pname}
+    cp -a ${finalAttrs.contents}/usr/share/icons $out/share/
 
-    install -Dm 644 ${appimageContents}/${pname}.desktop -t $out/share/applications/
+    install -Dm 644 ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications/
 
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace "AppRun" "${pname}"
+    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
+      --replace "AppRun" "${finalAttrs.pname}"
   '';
 
   meta = {
@@ -39,4 +34,4 @@ appimageTools.wrapType2 {
     mainProgram = "mobilecoin-wallet";
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/mo/mockoon/package.nix b/pkgs/by-name/mo/mockoon/package.nix
index 13df4f0911de..fa905d8762b9 100644
--- a/pkgs/by-name/mo/mockoon/package.nix
+++ b/pkgs/by-name/mo/mockoon/package.nix
@@ -4,29 +4,20 @@
   fetchurl,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "mockoon";
   version = "9.6.1";
-
   src = fetchurl {
-    url = "https://github.com/mockoon/mockoon/releases/download/v${version}/mockoon-${version}.x86_64.AppImage";
+    url = "https://github.com/mockoon/mockoon/releases/download/v${finalAttrs.version}/mockoon-${finalAttrs.version}.x86_64.AppImage";
     hash = "sha256-Y6DmoWGvNp0cvRYgDDMHul5K6CzhiWxMxVTR+W9PE5E=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -Dm 444 ${appimageContents}/${pname}.desktop -t $out/share/applications
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    install -Dm 444 ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
 
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
   '';
 
   meta = {
@@ -37,10 +28,10 @@ appimageTools.wrapType2 {
     '';
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     homepage = "https://mockoon.com";
-    changelog = "https://github.com/mockoon/mockoon/releases/tag/v${version}";
+    changelog = "https://github.com/mockoon/mockoon/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "mockoon";
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/mo/molotov/package.nix b/pkgs/by-name/mo/molotov/package.nix
index ddba3d4bc28a..636c3f8318e3 100644
--- a/pkgs/by-name/mo/molotov/package.nix
+++ b/pkgs/by-name/mo/molotov/package.nix
@@ -4,24 +4,21 @@
   fetchurl,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "molotov";
   version = "4.4.0";
   src = fetchurl {
-    url = "https://desktop-auto-upgrade.molotov.tv/linux/${version}/molotov.AppImage";
+    url = "https://desktop-auto-upgrade.molotov.tv/linux/${finalAttrs.version}/molotov.AppImage";
     sha256 = "sha256-l4Il6i8uXSeJqH3ITC8ZUpKXPQb0qcW7SpKx1R46XDc=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
+
   extraInstallCommands = ''
     install -m 444 -D \
-      ${appimageContents}/@molotovdesktop-wrapper.desktop \
-      $out/share/applications/${pname}.desktop
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
+      ${finalAttrs.contents}/@molotovdesktop-wrapper.desktop \
+      $out/share/applications/${finalAttrs.pname}.desktop
+    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
   '';
   meta = {
     description = "French TV service";
@@ -31,4 +28,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     mainProgram = "molotov";
   };
-}
+})
diff --git a/pkgs/by-name/mo/motrix/package.nix b/pkgs/by-name/mo/motrix/package.nix
index ca84e4b7aad2..be3987d1bde8 100644
--- a/pkgs/by-name/mo/motrix/package.nix
+++ b/pkgs/by-name/mo/motrix/package.nix
@@ -3,28 +3,20 @@
   appimageTools,
   fetchurl,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "motrix";
   version = "1.8.19";
-
   src = fetchurl {
-    url = "https://github.com/agalwood/Motrix/releases/download/v${version}/Motrix-${version}.AppImage";
+    url = "https://github.com/agalwood/Motrix/releases/download/v${finalAttrs.version}/Motrix-${finalAttrs.version}.AppImage";
     hash = "sha256-oSO+VH3bZcjnXjECqZgOmsvlOONbfgOq50qVLvHdKfo=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -Dm 444 ${appimageContents}/${pname}.desktop -t $out/share/applications
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    install -Dm 444 ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
 
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
   '';
 
   meta = {
@@ -36,4 +28,4 @@ appimageTools.wrapType2 {
     maintainers = [ ];
     mainProgram = "motrix";
   };
-}
+})
diff --git a/pkgs/by-name/no/notion-app-enhanced/package.nix b/pkgs/by-name/no/notion-app-enhanced/package.nix
index 45b47395f85a..5190cb79734a 100644
--- a/pkgs/by-name/no/notion-app-enhanced/package.nix
+++ b/pkgs/by-name/no/notion-app-enhanced/package.nix
@@ -3,25 +3,19 @@
   lib,
   fetchurl,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "notion-app-enhanced";
   version = "2.0.18-1";
-
   src = fetchurl {
-    url = "https://github.com/notion-enhancer/notion-repackaged/releases/download/v${version}/Notion-Enhanced-${version}.AppImage";
+    url = "https://github.com/notion-enhancer/notion-repackaged/releases/download/v${finalAttrs.version}/Notion-Enhanced-${finalAttrs.version}.AppImage";
     sha256 = "sha256-SqeMnoMzxxaViJ3NPccj3kyMc1xvXWULM6hQIDZySWY=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    install -m 444 -D ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
   '';
 
   meta = {
@@ -32,4 +26,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     mainProgram = "notion-app-enhanced";
   };
-}
+})
diff --git a/pkgs/by-name/nr/nrfconnect-bluetooth-low-energy/package.nix b/pkgs/by-name/nr/nrfconnect-bluetooth-low-energy/package.nix
index 00a4c05acedc..da7c27f874cd 100644
--- a/pkgs/by-name/nr/nrfconnect-bluetooth-low-energy/package.nix
+++ b/pkgs/by-name/nr/nrfconnect-bluetooth-low-energy/package.nix
@@ -6,32 +6,23 @@
   libxshmfence,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "nrfconnect-bluetooth-low-energy";
   version = "4.0.4";
-
   src = fetchurl {
-    url = "https://github.com/NordicPlayground/pc-nrfconnect-ble-standalone/releases/download/v${version}/nrfconnect-bluetooth-low-energy-${version}-x86_64.AppImage";
+    url = "https://github.com/NordicPlayground/pc-nrfconnect-ble-standalone/releases/download/v${finalAttrs.version}/nrfconnect-bluetooth-low-energy-${finalAttrs.version}-x86_64.AppImage";
     hash = "sha256-mL8ky/cYjNgfUJgE7W5LFK/w7Ky9Xx6E84UT668HRAk=";
-    name = "${pname}-${version}.AppImage";
-  };
-
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
+    name = "${finalAttrs.pname}-${finalAttrs.version}.AppImage";
   };
 
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraPkgs = pkgs: [
     segger-jlink-headless
     libxshmfence
   ];
 
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/nrfconnect-bluetooth-low-energy.desktop -t $out/share/applications
-    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/nrfconnect-bluetooth-low-energy.png \
+    install -Dm444 ${finalAttrs.contents}/nrfconnect-bluetooth-low-energy.desktop -t $out/share/applications
+    install -Dm444 ${finalAttrs.contents}/usr/share/icons/hicolor/512x512/apps/nrfconnect-bluetooth-low-energy.png \
       -t $out/share/icons/hicolor/512x512/apps
     substituteInPlace $out/share/applications/nrfconnect-bluetooth-low-energy.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=nrfconnect-bluetooth-low-energy'
@@ -45,4 +36,4 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [ stargate01 ];
     mainProgram = "nrfconnect-bluetooth-low-energy";
   };
-}
+})
diff --git a/pkgs/by-name/nr/nrfconnect/package.nix b/pkgs/by-name/nr/nrfconnect/package.nix
index 4fd9be6b7e0d..d2b5be3e41c0 100644
--- a/pkgs/by-name/nr/nrfconnect/package.nix
+++ b/pkgs/by-name/nr/nrfconnect/package.nix
@@ -6,31 +6,22 @@
   segger-jlink-headless,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "nrfconnect";
   version = "5.3.1";
-
   src = fetchurl {
-    url = "https://eu.files.nordicsemi.com/ui/api/v1/download?repoKey=web-assets-com_nordicsemi&path=external%2fswtools%2fncd%2flauncher%2fv${version}%2fnrfconnect-${version}-x86_64.AppImage";
+    url = "https://eu.files.nordicsemi.com/ui/api/v1/download?repoKey=web-assets-com_nordicsemi&path=external%2fswtools%2fncd%2flauncher%2fv${finalAttrs.version}%2fnrfconnect-${finalAttrs.version}-x86_64.AppImage";
     hash = "sha256-IRpY8D9jigQjWvBVEfFshqTV4h9/6OaJf9T178B2m/c=";
-    name = "${pname}-${version}.AppImage";
-  };
-
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
+    name = "${finalAttrs.pname}-${finalAttrs.version}.AppImage";
   };
 
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraPkgs = pkgs: [
     segger-jlink-headless
   ];
 
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/nrfconnect.desktop -t $out/share/applications
-    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/nrfconnect.png \
+    install -Dm444 ${finalAttrs.contents}/nrfconnect.desktop -t $out/share/applications
+    install -Dm444 ${finalAttrs.contents}/usr/share/icons/hicolor/512x512/apps/nrfconnect.png \
       -t $out/share/icons/hicolor/512x512/apps
     substituteInPlace $out/share/applications/nrfconnect.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=nrfconnect'
@@ -44,4 +35,4 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [ stargate01 ];
     mainProgram = "nrfconnect";
   };
-}
+})
diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
index 915574ad1bcc..72657b0cbe79 100644
--- a/pkgs/by-name/nu/nuclear/package.nix
+++ b/pkgs/by-name/nu/nuclear/package.nix
@@ -3,29 +3,23 @@
   lib,
   fetchurl,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "nuclear";
   version = "0.6.48";
-
   src = fetchurl {
     # Nuclear currently only publishes AppImage releases for x86_64, which is hardcoded in
     # the package name. We also hardcode the host arch in the release name, but should upstream
     # provide more arches, we should use stdenv.hostPlatform to determine the arch and choose
     # source URL accordingly.
-    url = "https://github.com/nukeop/nuclear/releases/download/v${version}/${pname}-v${version}-x86_64.AppImage";
+    url = "https://github.com/nukeop/nuclear/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-v${finalAttrs.version}-x86_64.AppImage";
     hash = "sha256-k3qGWPn+O4kazsrrZAYHIvSrrix9LNnnJgZGJqlJbJE=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    install -m 444 -D ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
   '';
 
   meta = {
@@ -36,4 +30,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     mainProgram = "nuclear";
   };
-}
+})
diff --git a/pkgs/by-name/pl/plexamp/package.nix b/pkgs/by-name/pl/plexamp/package.nix
index 48884cef6183..36c3d46daec5 100644
--- a/pkgs/by-name/pl/plexamp/package.nix
+++ b/pkgs/by-name/pl/plexamp/package.nix
@@ -5,29 +5,21 @@
   makeWrapper,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "plexamp";
   version = "4.13.2";
-
   src = fetchurl {
-    url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
-    name = "${pname}-${version}.AppImage";
+    url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${finalAttrs.version}.AppImage";
+    name = "${finalAttrs.pname}-${finalAttrs.version}.AppImage";
     hash = "sha512-Ww/QfMgmeghthfuGfc4Plv7vUKLikLf4R+SImG6TuYg0pDJ5psuHtXQezV0BurVRm6eQ+Ori+YGK2A52tCkcfw==";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
-    install -m 444 -D ${appimageContents}/plexamp.svg \
+    install -m 444 -D ${finalAttrs.contents}/plexamp.desktop $out/share/applications/plexamp.desktop
+    install -m 444 -D ${finalAttrs.contents}/plexamp.svg \
       $out/share/icons/hicolor/scalable/apps/plexamp.svg
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
     source "${makeWrapper}/nix-support/setup-hook"
     wrapProgram "$out/bin/plexamp" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
@@ -46,4 +38,4 @@ appimageTools.wrapType2 {
     ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/pr/protonup-qt/package.nix b/pkgs/by-name/pr/protonup-qt/package.nix
index ebed1818e564..19e70e92dab7 100644
--- a/pkgs/by-name/pr/protonup-qt/package.nix
+++ b/pkgs/by-name/pr/protonup-qt/package.nix
@@ -5,25 +5,19 @@
   makeWrapper,
   nix-update-script,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "protonup-qt";
   version = "2.15.1";
-
   src = fetchurl {
-    url = "https://github.com/DavidoTek/ProtonUp-Qt/releases/download/v${version}/ProtonUp-Qt-${version}-x86_64.AppImage";
+    url = "https://github.com/DavidoTek/ProtonUp-Qt/releases/download/v${finalAttrs.version}/ProtonUp-Qt-${finalAttrs.version}-x86_64.AppImage";
     hash = "sha256-/Xjvsf+gkHpSV4RGJJS5tCk4+f18AZ8+rqO4+vg36ME=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    install -Dm644 ${appimageContents}/net.davidotek.pupgui2.desktop $out/share/applications/protonup-qt.desktop
-    install -Dm644 ${appimageContents}/net.davidotek.pupgui2.png $out/share/pixmaps/protonup-qt.png
+    install -Dm644 ${finalAttrs.contents}/net.davidotek.pupgui2.desktop $out/share/applications/protonup-qt.desktop
+    install -Dm644 ${finalAttrs.contents}/net.davidotek.pupgui2.png $out/share/pixmaps/protonup-qt.png
     substituteInPlace $out/share/applications/protonup-qt.desktop \
       --replace-fail "Exec=net.davidotek.pupgui2" "Exec=protonup-qt" \
       --replace-fail "Icon=net.davidotek.pupgui2" "Icon=protonup-qt"
@@ -42,8 +36,8 @@ appimageTools.wrapType2 {
     license = lib.licenses.gpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "protonup-qt";
-    changelog = "https://github.com/DavidoTek/ProtonUp-Qt/releases/tag/v${version}";
+    changelog = "https://github.com/DavidoTek/ProtonUp-Qt/releases/tag/v${finalAttrs.version}";
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ michaelBelsanti ];
   };
-}
+})
diff --git a/pkgs/by-name/ra/raven-reader/package.nix b/pkgs/by-name/ra/raven-reader/package.nix
index 2190e780a2c0..7be2e1d75975 100644
--- a/pkgs/by-name/ra/raven-reader/package.nix
+++ b/pkgs/by-name/ra/raven-reader/package.nix
@@ -4,27 +4,22 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "raven-reader";
   version = "1.0.80";
   src = fetchurl {
-    url = "https://github.com/hello-efficiency-inc/raven-reader/releases/download/v${version}/Raven-Reader-${version}.AppImage";
+    url = "https://github.com/hello-efficiency-inc/raven-reader/releases/download/v${finalAttrs.version}/Raven-Reader-${finalAttrs.version}.AppImage";
     sha256 = "sha256-RkpUWM1hAH73ePpQPj2C3SOukLpcPXbaXmb1VbcHaSU=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraInstallCommands = ''
-    mkdir -p $out/share/${pname}
-    cp -a ${appimageContents}/locales $out/share/${pname}
-    cp -a ${appimageContents}/resources $out/share/${pname}
+    mkdir -p $out/share/${finalAttrs.pname}
+    cp -a ${finalAttrs.contents}/locales $out/share/${finalAttrs.pname}
+    cp -a ${finalAttrs.contents}/resources $out/share/${finalAttrs.pname}
 
-    install -m 444 -D ${appimageContents}/raven-reader.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/raven-reader.desktop -t $out/share/applications
 
-    cp -a ${appimageContents}/usr/share/icons $out/share/
+    cp -a ${finalAttrs.contents}/usr/share/icons $out/share/
 
     substituteInPlace $out/share/applications/raven-reader.desktop \
       --replace 'Exec=AppRun' 'Exec=raven-reader'
@@ -38,4 +33,4 @@ appimageTools.wrapType2 {
     maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/by-name/re/requestly/package.nix b/pkgs/by-name/re/requestly/package.nix
index bc748e5a04b6..a018ce69871b 100644
--- a/pkgs/by-name/re/requestly/package.nix
+++ b/pkgs/by-name/re/requestly/package.nix
@@ -4,23 +4,17 @@
   fetchurl,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "requestly";
   version = "26.6.29";
-
   src = fetchurl {
-    url = "https://github.com/requestly/requestly-desktop-app/releases/download/v${version}/Requestly-${version}.AppImage";
+    url = "https://github.com/requestly/requestly-desktop-app/releases/download/v${finalAttrs.version}/Requestly-${finalAttrs.version}.AppImage";
     hash = "sha256-TnHEt5CCGNb75KtDEzuDbkqba6V5Kqkl1JkPfHT6dPI=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -Dm 444 ${appimageContents}/${pname}.desktop -t $out/share/applications
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    install -Dm 444 ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
   '';
 
   meta = {
@@ -31,4 +25,4 @@ appimageTools.wrapType2 {
     maintainers = [ ];
     mainProgram = "requestly";
   };
-}
+})
diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
index 7e8c6a74b763..8f9a3cfb134f 100644
--- a/pkgs/by-name/si/simplenote/package.nix
+++ b/pkgs/by-name/si/simplenote/package.nix
@@ -6,26 +6,20 @@
   makeDesktopItem,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "simplenote";
   version = "2.27.1";
-
   src = fetchurl {
-    url = "https://github.com/Automattic/simplenote-electron/releases/download/v${version}/Simplenote-linux-${version}-x86_64.AppImage";
+    url = "https://github.com/Automattic/simplenote-electron/releases/download/v${finalAttrs.version}/Simplenote-linux-${finalAttrs.version}-x86_64.AppImage";
     hash = "sha512-jf9mnmf+5Xcowxgx7uizWVmv88gPdYwojQ2f+xhbqnXaHD3dSbcW2YdxiV3qjmFsRzUgwZvBVOGpOMvnSHuQDA==";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+    install -m 444 -D ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
 
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
   '';
 
   extraPkgs =
@@ -37,9 +31,9 @@ appimageTools.wrapType2 {
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
+      name = finalAttrs.pname;
       desktopName = "Simplenote";
-      exec = pname;
+      exec = finalAttrs.pname;
       icon = "simplenote";
       genericName = "Note Taking Application";
       comment = "Simplenote for Linux";
@@ -57,6 +51,6 @@ appimageTools.wrapType2 {
     license = lib.licenses.gpl2Plus;
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ _2zqa ];
-    changelog = "https://github.com/Automattic/simplenote-electron/releases/tag/v${version}/RELEASE-NOTES.md";
+    changelog = "https://github.com/Automattic/simplenote-electron/releases/tag/v${finalAttrs.version}/RELEASE-NOTES.md";
   };
-}
+})
diff --git a/pkgs/by-name/st/steam-art-manager/package.nix b/pkgs/by-name/st/steam-art-manager/package.nix
index 6cac1ddcde46..290762e2c56f 100644
--- a/pkgs/by-name/st/steam-art-manager/package.nix
+++ b/pkgs/by-name/st/steam-art-manager/package.nix
@@ -4,23 +4,19 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "steam-art-manager";
   version = "3.23.2";
   src = fetchurl {
-    url = "https://github.com/Tormak9970/Steam-Art-Manager/releases/download/v${version}/steam-art-manager.AppImage";
+    url = "https://github.com/Tormak9970/Steam-Art-Manager/releases/download/v${finalAttrs.version}/steam-art-manager.AppImage";
     hash = "sha256-pu++TG4GwniZYl2SOGjVzRmrQQfJRgwZkfznmX5j/Hg=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraInstallCommands = ''
-    install -m 444 -D "${appimageContents}/usr/share/applications/Steam Art Manager.desktop" $out/share/applications/steam-art-manager.desktop
-    install -m 444 -D "${appimageContents}/Steam Art Manager.png" $out/share/icons/hicolor/512x512/apps/steam-art-manager.png
+    install -m 444 -D "${finalAttrs.contents}/usr/share/applications/Steam Art Manager.desktop" $out/share/applications/steam-art-manager.desktop
+    install -m 444 -D "${finalAttrs.contents}/Steam Art Manager.png" $out/share/icons/hicolor/512x512/apps/steam-art-manager.png
     substituteInPlace $out/share/applications/steam-art-manager.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}' \
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}' \
       --replace 'Icon=Steam Art Manager' 'Icon=steam-art-manager'
   '';
 
@@ -32,4 +28,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     mainProgram = "steam-art-manager";
   };
-}
+})
diff --git a/pkgs/by-name/vi/via/package.nix b/pkgs/by-name/vi/via/package.nix
index 764fbe02847a..5cedfd998547 100644
--- a/pkgs/by-name/vi/via/package.nix
+++ b/pkgs/by-name/vi/via/package.nix
@@ -4,18 +4,14 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "via";
   version = "3.0.0";
   src = fetchurl {
-    url = "https://github.com/the-via/releases/releases/download/v${version}/via-${version}-linux.AppImage";
-    name = "via-${version}-linux.AppImage";
+    url = "https://github.com/the-via/releases/releases/download/v${finalAttrs.version}/via-${finalAttrs.version}-linux.AppImage";
+    name = "via-${finalAttrs.version}-linux.AppImage";
     sha256 = "sha256-+uTvmrqHK7L5VA/lUHCZZeRYPUrcVA+vjG7venxuHhs=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   profile = ''
     # Skip prompt to add udev rule.
@@ -24,10 +20,10 @@ appimageTools.wrapType2 {
   '';
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/via-nativia.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/via-nativia.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/via-nativia.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
 
     mkdir -p $out/etc/udev/rules.d
     echo 'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0666", TAG+="uaccess", TAG+="udev-acl"' > $out/etc/udev/rules.d/92-viia.rules
@@ -42,4 +38,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     mainProgram = "via";
   };
-}
+})
diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
index 6acffb414988..7b7b87a43423 100644
--- a/pkgs/by-name/zo/zoho-mail-desktop/package.nix
+++ b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
@@ -4,34 +4,25 @@
   fetchurl,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "zoho-mail-desktop";
   version = "1.10.3";
-
   src = fetchurl {
-    url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-x64-v${version}.AppImage";
+    url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-x64-v${finalAttrs.version}.AppImage";
     hash = "sha256-aUOEdjSkSgWx3wUZqYFJeZ+h0rToEGeP22iTYD8k6F4=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/zoho-mail-desktop.desktop \
+    install -Dm444 ${finalAttrs.contents}/zoho-mail-desktop.desktop \
       $out/share/applications/zoho-mail-desktop.desktop
 
     for size in 16 32 48 64 128 256 512 1024; do
-      install -Dm444 ${appimageContents}/usr/share/icons/hicolor/''${size}x''${size}/apps/zoho-mail-desktop.png \
+      install -Dm444 ${finalAttrs.contents}/usr/share/icons/hicolor/''${size}x''${size}/apps/zoho-mail-desktop.png \
         $out/share/icons/hicolor/''${size}x''${size}/apps/zoho-mail-desktop.png
     done
 
     substituteInPlace $out/share/applications/zoho-mail-desktop.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+      --replace-fail 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
   '';
 
   meta = {
@@ -43,4 +34,4 @@ appimageTools.wrapType2 {
     mainProgram = "zoho-mail-desktop";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
