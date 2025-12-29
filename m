From: "binarydigitz01" <binarydigitz01@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maptool: Bump openjfx to openjfx21
Date: Mon, 29 Dec 2025 14:09:56 +0000
Message-ID: <475052.patch.bffd18ca1710@nixpkgs.nixlore.dev>
In-Reply-To: <475052@nixpkgs.nixlore.dev>
References: <475052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475052/commits/bffd18ca1710afd3474ff716dc6c484ef55c7093
X-GitHub-Login: binarydigitz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openjfx by default is resolved to openjfx17, which builds using
gradle 7, which is EOL.
---
 pkgs/by-name/ma/maptool/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/maptool/package.nix b/pkgs/by-name/ma/maptool/package.nix
index 390cb0ee17ed..d808edffe933 100644
--- a/pkgs/by-name/ma/maptool/package.nix
+++ b/pkgs/by-name/ma/maptool/package.nix
@@ -7,7 +7,7 @@
   jre,
   libarchive,
   makeDesktopItem,
-  openjfx,
+  openjfx21,
   stdenvNoCC,
   wrapGAppsHook3,
 }:
@@ -47,9 +47,9 @@ let
 
   classpath =
     lib.concatMap (mod: [
-      "${openjfx}/modules_src/javafx.${mod}/module-info.java"
-      "${openjfx}/modules/javafx.${mod}"
-      "${openjfx}/modules_libs/javafx.${mod}"
+      "${openjfx21}/modules_src/javafx.${mod}/module-info.java"
+      "${openjfx21}/modules/javafx.${mod}"
+      "${openjfx21}/modules_libs/javafx.${mod}"
     ]) javafxModules
     ++ [ "$out/${appClasspath}/*" ];
 
