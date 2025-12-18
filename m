From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jan: 0.6.10 -> 0.7.5
Date: Thu, 18 Dec 2025 21:19:14 +0000
Message-ID: <472180.patch.f5a8836dea30@nixpkgs.nixlore.dev>
In-Reply-To: <472180@nixpkgs.nixlore.dev>
References: <472180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472180/commits/f5a8836dea30935f297ee20c75721b2acee0a3c5
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jan/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index d10693fc1729..a0f1a65d20dd 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -2,14 +2,17 @@
   lib,
   appimageTools,
   fetchurl,
+  config,
+  cudaPackages,
+  cudaSupport ? config.cudaSupport,
 }:
 
 let
   pname = "Jan";
-  version = "0.6.10";
+  version = "0.7.5";
   src = fetchurl {
     url = "https://github.com/menloresearch/jan/releases/download/v${version}/jan_${version}_amd64.AppImage";
-    hash = "sha256-eag8c/Jp2ahV71kEuFoT2rmz0S9RPbiqy5YBO0Z+ICY=";
+    hash = "sha256-RIEBpeogNIDPMpoY5Gk8q4+t7jxcWJEZLPqJHWyaVk4=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
@@ -22,6 +25,12 @@ appimageTools.wrapType2 {
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 
+  extraPkgs =
+    pkgs:
+    lib.optionals cudaSupport [
+      cudaPackages.cudatoolkit
+    ];
+
   meta = {
     changelog = "https://github.com/menloresearch/jan/releases/tag/v${version}";
     description = "Jan is an open source alternative to ChatGPT that runs 100% offline on your computer";
