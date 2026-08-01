From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supersonic: 0.21.1 -> 0.22.0
Date: Sat, 01 Aug 2026 22:53:19 +0000
Message-ID: <548253.patch.2f0c5b3f6ffa@nixpkgs.nixlore.dev>
In-Reply-To: <548253@nixpkgs.nixlore.dev>
References: <548253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548253/commits/2f0c5b3f6ffabf5474d5dfb086e5ca6b0706de1b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Combined X11/Wayland build, throw on supersonic-wayland.

Co-authored-by: Brendan Taylor <bct@diffeq.com>
(cherry picked from commit f15878df64f27fb7204331a357387db722a4b4bc)
---
 pkgs/by-name/su/supersonic/package.nix | 29 +++++++++++---------------
 pkgs/top-level/aliases.nix             |  1 +
 pkgs/top-level/all-packages.nix        |  4 ----
 3 files changed, 13 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/su/supersonic/package.nix b/pkgs/by-name/su/supersonic/package.nix
index 42d15192a6b7..2f9caf6fe321 100644
--- a/pkgs/by-name/su/supersonic/package.nix
+++ b/pkgs/by-name/su/supersonic/package.nix
@@ -19,21 +19,24 @@
   libxkbcommon,
   libglvnd,
   mpv-unwrapped,
-  waylandSupport ? false,
 }:
 
 buildGoModule (finalAttrs: {
-  pname = "supersonic" + lib.optionalString waylandSupport "-wayland";
-  version = "0.21.1";
+  pname = "supersonic";
+  version = "0.22.0";
 
   src = fetchFromGitHub {
     owner = "dweymouth";
     repo = "supersonic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jKmkj7Y3D2Af7XNOkLY3sknOelvId649NZXpu/fU7ko=";
+    hash = "sha256-Ynw/NLDk2AVmn30llFtt/A9hEheUZ+/VZqXOIdiUSxQ=";
   };
 
-  vendorHash = "sha256-Qg5OWg+iFcGuD8E3/7YwmmciiRGdUFNSHLrEAaqRmnQ=";
+  vendorHash = "sha256-W5Uwma72lqJB+QHkSasi7WArsYlfXLVPph9TlDSxFEk=";
+
+  # "go mod vendor" fails to build; go-gl/glfw fails with an error like:
+  # xdg-shell-client-protocol.h: No such file or directory
+  proxyVendor = true;
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -43,8 +46,7 @@ buildGoModule (finalAttrs: {
     desktopToDarwinBundle
   ];
 
-  # go-glfw doesn't support both X11 and Wayland in single build
-  tags = [ "migrated_fynedo" ] ++ lib.optionals waylandSupport [ "wayland" ];
+  tags = [ "migrated_fynedo" ];
 
   buildInputs = [
     libglvnd
@@ -53,15 +55,11 @@ buildGoModule (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libxxf86vm
     libx11
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && !waylandSupport) [
     libxrandr
     libxinerama
     libxcursor
     libxi
     libxext
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && waylandSupport) [
     wayland
     wayland-protocols
     libxkbcommon
@@ -73,9 +71,6 @@ buildGoModule (finalAttrs: {
         mkdir -p $out/share/icons/hicolor/$dimensions/apps
         cp res/appicon-$dimension.png $out/share/icons/hicolor/$dimensions/apps/${finalAttrs.meta.mainProgram}.png
     done
-  ''
-  + lib.optionalString waylandSupport ''
-    mv $out/bin/supersonic $out/bin/${finalAttrs.meta.mainProgram}
   '';
 
   desktopItems = [
@@ -83,7 +78,7 @@ buildGoModule (finalAttrs: {
       name = finalAttrs.meta.mainProgram;
       exec = finalAttrs.meta.mainProgram;
       icon = finalAttrs.meta.mainProgram;
-      desktopName = "Supersonic" + lib.optionalString waylandSupport " (Wayland)";
+      desktopName = "Supersonic";
       genericName = "Subsonic Client";
       comment = finalAttrs.meta.description;
       type = "Application";
@@ -95,11 +90,11 @@ buildGoModule (finalAttrs: {
   ];
 
   meta = {
-    mainProgram = "supersonic" + lib.optionalString waylandSupport "-wayland";
+    mainProgram = "supersonic";
     description = "Lightweight cross-platform desktop client for Subsonic music servers";
     homepage = "https://github.com/dweymouth/supersonic";
     changelog = "https://github.com/dweymouth/supersonic/releases/tag/${finalAttrs.src.tag}";
-    platforms = lib.platforms.linux ++ lib.optionals (!waylandSupport) lib.platforms.darwin;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       zane
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f64f2c5e6001..6a8f3524ed2b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2034,6 +2034,7 @@ mapAliases {
   sumalibs = throw "'sumalibs' has been removed as it was archived upstream and broken with GCC 14"; # Added 2025-06-14
   sumatra = throw "'sumatra' has been removed as it was archived upstream and broken with GCC 14"; # Added 2025-06-14
   sumneko-lua-language-server = throw "'sumneko-lua-language-server' has been renamed to/replaced by 'lua-language-server'"; # Converted to throw 2025-10-27
+  supersonic-wayland = throw "'supersonic-wayland' has been removed as its functionality has been incorporated into 'supersonic'"; # Added 2026-07-25
   superTux = warnAlias "'superTux' has been renamed to 'supertux'" supertux; # Added 2026-02-12
   superTuxKart = warnAlias "'superTuxKart' has been renamed to 'supertuxkart'" supertuxkart; # Added 2026-02-12
   surge-XT = warnAlias "'surge-XT' has been renamed to 'surge-xt'" surge-xt; # Added 2026-02-12
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6af3ea3b481..a9d7343eb4e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9876,10 +9876,6 @@ with pkgs;
     pythonBindings = true;
   };
 
-  supersonic-wayland = supersonic.override {
-    waylandSupport = true;
-  };
-
   synergyWithoutGUI = synergy.override { withGUI = false; };
 
   tabbed = callPackage ../applications/window-managers/tabbed {
