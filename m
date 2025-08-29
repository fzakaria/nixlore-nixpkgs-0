From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wbg: 1.2.0 -> 1.3.0
Date: Fri, 29 Aug 2025 11:51:00 +0000
Message-ID: <438234.patch.73bf19e2812f@nixpkgs.nixlore.dev>
In-Reply-To: <438234@nixpkgs.nixlore.dev>
References: <438234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438234/commits/73bf19e2812f9d6c65d8d0b92382e73280882877
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/dnkl/wbg/compare/1.2.0...1.3.0

Changelog: https://codeberg.org/dnkl/wbg/releases/tag/1.3.0
---
 pkgs/by-name/wb/wbg/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wb/wbg/package.nix b/pkgs/by-name/wb/wbg/package.nix
index 1d304d498033..19baf11415c9 100644
--- a/pkgs/by-name/wb/wbg/package.nix
+++ b/pkgs/by-name/wb/wbg/package.nix
@@ -10,6 +10,7 @@
   wayland,
   wayland-scanner,
   wayland-protocols,
+  libjxl,
   enablePNG ? true,
   enableJPEG ? true,
   enableWebp ? true,
@@ -19,16 +20,16 @@
   libwebp,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wbg";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "dnkl";
     repo = "wbg";
-    rev = version;
-    hash = "sha256-zd5OWC0r/75IaeKy5xjV+pQefRy48IcFTxx93iy0a0Q=";
+    tag = finalAttrs.version;
+    hash = "sha256-qEdl3dKeAfWWZ7+8MF59fAvtoELLA+C4680yFNsHhrY=";
   };
 
   nativeBuildInputs = [
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    libjxl
     pixman
     tllist
     wayland
@@ -63,10 +65,10 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Wallpaper application for Wayland compositors";
     homepage = "https://codeberg.org/dnkl/wbg";
-    changelog = "https://codeberg.org/dnkl/wbg/releases/tag/${version}";
+    changelog = "https://codeberg.org/dnkl/wbg/releases/tag/${finalAttrs.version}";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ ];
     platforms = with lib.platforms; linux;
     mainProgram = "wbg";
   };
-}
+})
