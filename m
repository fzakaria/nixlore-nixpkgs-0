From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] betterdiscord-installer: switch to finalAttrs pattern in appimageTools
Date: Sun, 16 Aug 2026 16:56:15 +0000
Message-ID: <553377.patch.94311f6fccdc@nixpkgs.nixlore.dev>
In-Reply-To: <553377@nixpkgs.nixlore.dev>
References: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377/commits/94311f6fccdcafa91f5cd3be6f8effaccf63a6da
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/betterdiscord-installer/package.nix       | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/be/betterdiscord-installer/package.nix b/pkgs/by-name/be/betterdiscord-installer/package.nix
index 72137a628372..71799581a836 100644
--- a/pkgs/by-name/be/betterdiscord-installer/package.nix
+++ b/pkgs/by-name/be/betterdiscord-installer/package.nix
@@ -4,25 +4,23 @@
   fetchurl,
   nix-update-script,
 }:
-let
+
+appimageTools.wrapType2 (finalAttrs: {
   pname = "betterdiscord-installer";
   version = "1.3.0";
 
   src = fetchurl {
-    url = "https://github.com/BetterDiscord/Installer/releases/download/v${version}/Betterdiscord-Linux.AppImage";
+    url = "https://github.com/BetterDiscord/Installer/releases/download/v${finalAttrs.version}/Betterdiscord-Linux.AppImage";
     hash = "sha256-In5J6TWoJsFODDwMXd1lMg3341IZJD2OJebVtgISxP0=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
+  extraPkgs = pkgs: [ pkgs.libxshmfence ];
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/betterdiscord-installer.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/betterdiscord-installer.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/betterdiscord-installer.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=betterdiscord-installer'
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -36,4 +34,4 @@ appimageTools.wrapType2 {
     mainProgram = "betterdiscord-installer";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
