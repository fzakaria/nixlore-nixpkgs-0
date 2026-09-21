From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/44] qpaeq: use copyDesktopItems for desktop entry installation, make exec path relative
Date: Mon, 21 Sep 2026 07:20:50 +0000
Message-ID: <565437.patch.9f2cfff9d9e5@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/9f2cfff9d9e534fb1fe949a28d4e07a5953fee4d
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qp/qpaeq/package.nix | 39 +++++++++++++++++--------------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/qp/qpaeq/package.nix b/pkgs/by-name/qp/qpaeq/package.nix
index 1c382fc44a48..a2bf430a6aae 100644
--- a/pkgs/by-name/qp/qpaeq/package.nix
+++ b/pkgs/by-name/qp/qpaeq/package.nix
@@ -3,30 +3,19 @@
   stdenv,
   pulseaudio,
   makeDesktopItem,
+  copyDesktopItems,
   qt5,
   python3,
 }:
 
-let
-  desktopItem = makeDesktopItem {
-    name = "qpaeq";
-    exec = "@out@/bin/qpaeq";
-    icon = "audio-volume-high";
-    desktopName = "qpaeq";
-    genericName = "Audio equalizer";
-    categories = [
-      "AudioVideo"
-      "Audio"
-      "Mixer"
-    ];
-    startupNotify = false;
-  };
-in
 stdenv.mkDerivation {
   pname = "qpaeq";
   inherit (pulseaudio) version src;
 
-  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+    copyDesktopItems
+  ];
 
   buildInputs = [
     (python3.withPackages (
@@ -40,17 +29,31 @@ stdenv.mkDerivation {
   dontBuild = true;
   dontConfigure = true;
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "qpaeq";
+      exec = "qpaeq";
+      icon = "audio-volume-high";
+      desktopName = "qpaeq";
+      genericName = "Audio equalizer";
+      categories = [
+        "AudioVideo"
+        "Audio"
+        "Mixer"
+      ];
+      startupNotify = false;
+    })
+  ];
+
   installPhase = ''
     runHook preInstall
     install -D ./src/utils/qpaeq $out/bin/qpaeq
-    install -D ${desktopItem}/share/applications/qpaeq.desktop $out/share/applications/qpaeq.desktop
     runHook postInstall
   '';
 
   preFixup = ''
     sed "s|,sip|,PyQt5.sip|g" -i $out/bin/qpaeq
     wrapQtApp $out/bin/qpaeq
-    sed "s|@out@|$out|g" -i $out/share/applications/qpaeq.desktop
   '';
 
   meta = {
