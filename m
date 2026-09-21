From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/44] a-keys-path: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:54 +0000
Message-ID: <565437.patch.a12190bd1d33@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/a12190bd1d33c1941e5f73ad954cb510383bb1d7
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/a-/a-keys-path/package.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
index ef202b520e1b..2d2389794c4a 100644
--- a/pkgs/by-name/a-/a-keys-path/package.nix
+++ b/pkgs/by-name/a-/a-keys-path/package.nix
@@ -51,15 +51,17 @@ stdenv.mkDerivation (finalAttrs: {
     libglvnd
   ];
 
-  desktopItem = makeDesktopItem {
-    name = "a-keys-path";
-    exec = "a-keys-path";
-    icon = "a-keys-path";
-    desktopName = "a-keys-path";
-    comment = "A game where you build your way with your keys";
-    genericName = "A Key's Path";
-    categories = [ "Game" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "a-keys-path";
+      exec = "a-keys-path";
+      icon = "a-keys-path";
+      desktopName = "a-keys-path";
+      comment = "A game where you build your way with your keys";
+      genericName = "A Key's Path";
+      categories = [ "Game" ];
+    })
+  ];
 
   buildPhase = ''
     runHook preBuild
@@ -95,9 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -D icon.png $out/share/icons/hicolor/256x256/apps/a-keys-path.png
 
-    install -Dm644 ${finalAttrs.desktopItem}/share/applications/a-keys-path.desktop \
-      $out/share/applications/a-keys-path.desktop
-
     runHook postInstall
   '';
 
