From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymapp: cleanup arguments
Date: Sat, 15 Nov 2025 19:40:01 +0000
Message-ID: <462021.patch.e205220230c6@nixpkgs.nixlore.dev>
In-Reply-To: <462021@nixpkgs.nixlore.dev>
References: <462021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462021/commits/e205220230c6e3d47f085332227489146514abac
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

callPackage will add the needed arguments to the platform specific files
---
 pkgs/by-name/ke/keymapp/package.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/by-name/ke/keymapp/package.nix b/pkgs/by-name/ke/keymapp/package.nix
index afbeb5bd3c75..d7b22651ac34 100644
--- a/pkgs/by-name/ke/keymapp/package.nix
+++ b/pkgs/by-name/ke/keymapp/package.nix
@@ -3,14 +3,6 @@
   lib,
   fetchurl,
   callPackage,
-  autoPatchelfHook,
-  wrapGAppsHook4,
-  libusb1,
-  libsoup_3,
-  webkitgtk_4_1,
-  makeDesktopItem,
-  copyDesktopItems,
-  undmg,
 }:
 let
   pname = "keymapp";
@@ -55,7 +47,6 @@ if stdenv.hostPlatform.isDarwin then
       version
       src
       meta
-      undmg
       ;
   }
 else
@@ -65,12 +56,5 @@ else
       version
       src
       meta
-      libusb1
-      libsoup_3
-      webkitgtk_4_1
-      autoPatchelfHook
-      wrapGAppsHook4
-      copyDesktopItems
-      makeDesktopItem
       ;
   }
