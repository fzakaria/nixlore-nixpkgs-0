From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] weasis: Add support for aarch64-linux
Date: Wed, 20 Aug 2025 12:05:00 +0000
Message-ID: <435242.patch.317c9f4bce25@nixpkgs.nixlore.dev>
In-Reply-To: <435242@nixpkgs.nixlore.dev>
References: <435242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435242/commits/317c9f4bce25491d49083aa48a626bcbe734103e
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weasis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
index 3018969868ce..2939032bb654 100644
--- a/pkgs/by-name/we/weasis/package.nix
+++ b/pkgs/by-name/we/weasis/package.nix
@@ -13,6 +13,7 @@ let
     attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   platform = selectSystem {
     "x86_64-linux" = "linux-x86-64";
+    "aarch64-linux" = "linux-aarch64";
     "aarch64-darwin" = "macosx-aarch64";
   };
 
@@ -85,8 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
       epl20
     ];
     maintainers = [ ];
-    platforms = [
-      "x86_64-linux"
+    platforms = lib.platforms.linux ++ [
       "aarch64-darwin"
     ];
     mainProgram = "Weasis";
