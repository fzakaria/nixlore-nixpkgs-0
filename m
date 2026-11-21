From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmeet: use finalAttrs
Date: Sat, 21 Nov 2026 13:34:16 +0000
Message-ID: <591310.patch.af21728f7e25@nixpkgs.nixlore.dev>
In-Reply-To: <591310@nixpkgs.nixlore.dev>
References: <591310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591310/commits/af21728f7e25130a6804219234561bdb1b332c48
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmeet/package.nix | 30 +++++++++++++-----------------
 1 file changed, 13 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/km/kmeet/package.nix b/pkgs/by-name/km/kmeet/package.nix
index c93d3912a05a..0947b88d94ea 100644
--- a/pkgs/by-name/km/kmeet/package.nix
+++ b/pkgs/by-name/km/kmeet/package.nix
@@ -4,29 +4,25 @@
   appimageTools,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "kmeet";
   version = "2.1.0";
 
   src = fetchurl {
-    url = "https://download.storage5.infomaniak.com/meet/kmeet-desktop-${version}-linux-x86_64.AppImage";
-    name = "kmeet-${version}.AppImage";
+    url = "https://download.storage5.infomaniak.com/meet/kmeet-desktop-${finalAttrs.version}-linux-x86_64.AppImage";
+    name = "kmeet-${finalAttrs.version}.AppImage";
     hash = "sha256-VkiDS6r+myAu4CfC9RV2HVdoxnOLTHC4xqKSgqyZy30=";
   };
 
-  extraInstallCommands =
-    let
-      contents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      mkdir -p "$out/share/applications"
-      mkdir -p "$out/share/lib/kmeet"
-      cp -r ${contents}/{locales,resources} "$out/share/lib/kmeet"
-      cp -r ${contents}/usr/* "$out"
-      cp "${contents}/kMeet.desktop" "$out/share/applications/"
-      mv "$out/bin/kmeet" "$out/bin/${meta.mainProgram}" || true
-      substituteInPlace $out/share/applications/kMeet.desktop --replace 'Exec=AppRun' 'Exec=${meta.mainProgram}'
-    '';
+  extraInstallCommands = ''
+    mkdir -p "$out/share/applications"
+    mkdir -p "$out/share/lib/kmeet"
+    cp -r ${finalAttrs.contents}/{locales,resources} "$out/share/lib/kmeet"
+    cp -r ${finalAttrs.contents}/usr/* "$out"
+    cp "${finalAttrs.contents}/kMeet.desktop" "$out/share/applications/"
+    mv "$out/bin/kmeet" "$out/bin/kmeet" || true
+    substituteInPlace $out/share/applications/kMeet.desktop --replace 'Exec=AppRun' 'Exec=kmeet'
+  '';
 
   meta = {
     description = "Organise secure online meetings via your web browser, your mobile, your tablet or your computer";
@@ -41,4 +37,4 @@ appimageTools.wrapType2 rec {
       computer.
     '';
   };
-}
+})
