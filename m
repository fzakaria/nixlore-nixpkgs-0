From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trigger: 0.6.6.1 -> 0.6.7
Date: Thu, 19 Nov 2026 15:41:02 +0000
Message-ID: <590504.patch.90cac700dff1@nixpkgs.nixlore.dev>
In-Reply-To: <590504@nixpkgs.nixlore.dev>
References: <590504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590504/commits/90cac700dff117fcf9b464fecb7881f22f5144b5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/tr/trigger/package.nix | 27 ++++++---------------------
 1 file changed, 6 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/tr/trigger/package.nix b/pkgs/by-name/tr/trigger/package.nix
index 25d93bfef1fb..e774da42517a 100644
--- a/pkgs/by-name/tr/trigger/package.nix
+++ b/pkgs/by-name/tr/trigger/package.nix
@@ -13,21 +13,17 @@
   libGL,
   glew,
   tinyxml-2,
-  copyDesktopItems,
-  makeDesktopItem,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "trigger-rally";
-  version = "0.6.6.1";
+  version = "0.6.7";
 
   src = fetchurl {
     url = "mirror://sourceforge/trigger-rally/trigger-rally-${finalAttrs.version}.tar.gz";
-    sha256 = "016bc2hczqscfmngacim870hjcsmwl8r3aq8x03vpf22s49nw23z";
+    hash = "sha256-ZAaR+jzhKX8oyYP4dRTcbzAsKJZqxgo72l+CWVxr3+c=";
   };
 
-  nativeBuildInputs = [ copyDesktopItems ];
-
   buildInputs = [
     SDL2
     freealut
@@ -52,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "prefix=${placeholder "out"}"
+    # Hardcoded to /usr/share/… upstream
+    "LOC_DESKTOPFILE=${placeholder "out"}/share/applications"
+    "LOC_APPDATAFILE=${placeholder "out"}/share/metainfo"
   ];
 
   enableParallelBuilding = true;
@@ -64,23 +63,9 @@ stdenv.mkDerivation (finalAttrs: {
     EOF
     chmod +x $out/bin/trigger-rally
 
-    install -Dm644 $out/share/games/trigger-rally/icon/trigger-rally-icons.svg $out/share/icons/hicolor/scalable/trigger.svg
+    install -Dm644 $out/share/games/trigger-rally/icon/trigger-rally-icons.svg $out/share/icons/hicolor/scalable/apps/trigger-rally.svg
   '';
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "Trigger";
-      exec = "trigger-rally";
-      icon = "trigger";
-      desktopName = "Trigger";
-      comment = "Fast-paced 3D single-player rally racing game";
-      categories = [
-        "Game"
-        "ActionGame"
-      ];
-    })
-  ];
-
   meta = {
     description = "Fast-paced single-player racing game";
     mainProgram = "trigger-rally";
