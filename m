From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _90secondportraits: inline let bindings to reflect new finalAttrs pattern
Date: Mon, 16 Nov 2026 22:47:02 +0000
Message-ID: <589215.patch.e23e38694267@nixpkgs.nixlore.dev>
In-Reply-To: <589215@nixpkgs.nixlore.dev>
References: <589215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589215/commits/e23e38694267ed8b10b2eaf28e2be91980c2f071
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/_9/_90secondportraits/package.nix | 43 ++++++++-----------
 1 file changed, 18 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/_9/_90secondportraits/package.nix b/pkgs/by-name/_9/_90secondportraits/package.nix
index 1639f6cada32..48d9e127ec2e 100644
--- a/pkgs/by-name/_9/_90secondportraits/package.nix
+++ b/pkgs/by-name/_9/_90secondportraits/package.nix
@@ -12,35 +12,14 @@
   zip,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "90secondportraits";
-
-  icon = fetchurl {
-    url = "http://tangramgames.dk/img/thumb/90secondportraits.png";
-    sha256 = "13k6cq8s7jw77j81xfa5ri41445m778q6iqbfplhwdpja03c6faw";
-  };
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
-in
-stdenv.mkDerivation rec {
-  inherit pname desktopItems;
   version = "1.01b";
 
   src = fetchFromGitHub {
     owner = "SimonLarsen";
     repo = "90-Second-Portraits";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-xxgB8Aw7QTK9lPus7Q4E7iP2/rRfCwwiYbk5NqzujHI=";
     fetchSubmodules = true;
   };
@@ -60,6 +39,21 @@ stdenv.mkDerivation rec {
     zip
   ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "90secondportraits";
+      exec = "90secondportraits";
+      icon = fetchurl {
+        url = "http://tangramgames.dk/img/thumb/90secondportraits.png";
+        hash = "sha256-XDnDBlDyNg7pdQtHg9E5tRASSMxFuR6QPIfLoxFmZo4=";
+      };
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
@@ -89,5 +83,4 @@ stdenv.mkDerivation rec {
     ];
     downloadPage = "http://tangramgames.dk/games/90secondportraits";
   };
-
-}
+})
