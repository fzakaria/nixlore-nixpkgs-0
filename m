From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _90secondportraits: move pname and desktopItems out of let binding, switch to hash, finalAttrs pattern
Date: Wed, 03 Jun 2026 15:02:11 +0000
Message-ID: <527612.patch.b85c329b6e49@nixpkgs.nixlore.dev>
In-Reply-To: <527612@nixpkgs.nixlore.dev>
References: <527612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527612/commits/b85c329b6e491b5a54aef516c0e7257664b5ca90
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../by-name/_9/_90secondportraits/package.nix | 37 +++++++++----------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/_9/_90secondportraits/package.nix b/pkgs/by-name/_9/_90secondportraits/package.nix
index 1639f6cada32..1e4a14b3122a 100644
--- a/pkgs/by-name/_9/_90secondportraits/package.nix
+++ b/pkgs/by-name/_9/_90secondportraits/package.nix
@@ -13,34 +13,19 @@
 }:
 
 let
-  pname = "90secondportraits";
-
   icon = fetchurl {
     url = "http://tangramgames.dk/img/thumb/90secondportraits.png";
-    sha256 = "13k6cq8s7jw77j81xfa5ri41445m778q6iqbfplhwdpja03c6faw";
+    hash = "sha256-XDnDBlDyNg7pdQtHg9E5tRASSMxFuR6QPIfLoxFmZo4=";
   };
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "90secondportraits";
-      exec = pname;
-      icon = icon;
-      comment = "A silly speed painting game";
-      desktopName = "90 Second Portraits";
-      genericName = "90secondportraits";
-      categories = [ "Game" ];
-    })
-  ];
-
 in
-stdenv.mkDerivation rec {
-  inherit pname desktopItems;
+stdenv.mkDerivation (finalAttrs: {
+  pname = "90secondportraits";
   version = "1.01b";
 
   src = fetchFromGitHub {
     owner = "SimonLarsen";
     repo = "90-Second-Portraits";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-xxgB8Aw7QTK9lPus7Q4E7iP2/rRfCwwiYbk5NqzujHI=";
     fetchSubmodules = true;
   };
@@ -60,6 +45,18 @@ stdenv.mkDerivation rec {
     zip
   ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "90secondportraits";
+      exec = finalAttrs.pname;
+      icon = icon;
+      comment = "A silly speed painting game";
+      desktopName = "90 Second Portraits";
+      genericName = "90secondportraits";
+      categories = [ "Game" ];
+    })
+  ];
+
   buildPhase = ''
     runHook preBuild
     zip -9 -r 90secondportraits.love ./*
@@ -90,4 +87,4 @@ stdenv.mkDerivation rec {
     downloadPage = "http://tangramgames.dk/games/90secondportraits";
   };
 
-}
+})
