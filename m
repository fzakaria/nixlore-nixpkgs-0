From: "lortane" <lortane@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vital: add desktop entry, fix license
Date: Tue, 12 Aug 2025 07:23:55 +0000
Message-ID: <433015.patch.e3ee153e74cc@nixpkgs.nixlore.dev>
In-Reply-To: <433015@nixpkgs.nixlore.dev>
References: <433015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433015/commits/e3ee153e74cc889d3da5c456af38382340a178b5
X-GitHub-Login: lortane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Install .desktop via copyDesktopItems with Categories=AudioVideo;Audio;Music;.
- Install 256x256 icon.
- Set meta.license = unfree (per upstream EULA).
- Add maintainer lortane.
- Built locally on x86_64-linux; nixpkgs-review -p vital passed.
---
 maintainers/maintainer-list.nix   |  6 +++++
 pkgs/by-name/vi/vital/package.nix | 39 +++++++++++++++++++++++++++----
 2 files changed, 40 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 03c174352385..1731475b1217 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14673,6 +14673,12 @@
     githubId = 542154;
     name = "Lorenz Leutgeb";
   };
+  lortane = {
+    email = "lortane@pm.me";
+    github = "lortane";
+    githubId = 61233304;
+    name = "Lorenzo Ortiz";
+  };
   loskutov = {
     email = "ignat.loskutov@gmail.com";
     github = "loskutov";
diff --git a/pkgs/by-name/vi/vital/package.nix b/pkgs/by-name/vi/vital/package.nix
index a5c964cde693..8b6aa1ab9c79 100644
--- a/pkgs/by-name/vi/vital/package.nix
+++ b/pkgs/by-name/vi/vital/package.nix
@@ -2,8 +2,11 @@
   lib,
   stdenv,
   fetchzip,
+  fetchurl,
   autoPatchelfHook,
   makeBinaryWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
 
   alsa-lib,
   libjack2,
@@ -14,6 +17,12 @@
   zenity,
 }:
 
+let
+  iconPng = fetchurl {
+    url = "https://vital.audio/images/vital_full_no_background.png";
+    sha256 = "sha256-Qvt1v+9DVfrTFSZvi/zRf8iXZsej6Sq7KZhOjOYKpvo=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vital";
   version = "1.5.5";
@@ -28,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoPatchelfHook
     makeBinaryWrapper
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -65,19 +75,38 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       }"
 
+    ln -s $out/bin/Vital $out/bin/vital
+
+    install -D ${iconPng} $out/share/icons/hicolor/256x256/apps/vital.png
+
     runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      exec = finalAttrs.meta.mainProgram;
+      name = "vital";
+      icon = "vital";
+      comment = finalAttrs.meta.description;
+      desktopName = "Vital";
+      categories = [
+        "AudioVideo"
+        "Audio"
+        "Music"
+      ];
+    })
+  ];
+
   meta = with lib; {
     description = "Spectral warping wavetable synth";
     homepage = "https://vital.audio/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = with licenses; [
-      unfree
-      gpl3Plus
-    ];
+    license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ PowerUser64 ];
+    maintainers = with maintainers; [
+      PowerUser64
+      lortane
+    ];
     mainProgram = "Vital";
   };
 })
