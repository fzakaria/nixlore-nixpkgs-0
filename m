From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wlroots: fix build on FreeBSD
Date: Fri, 20 Feb 2026 17:13:22 +0000
Message-ID: <492527.patch.cebe295fc87c@nixpkgs.nixlore.dev>
In-Reply-To: <492527@nixpkgs.nixlore.dev>
References: <492527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492527/commits/cebe295fc87cd27c517635fca17cd00a4c0b123e
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wlroots/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 88b6304871ed..d59d4fcb5c57 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -27,6 +27,7 @@
   libliftoff,
   libdisplay-info,
   lcms2,
+  evdev-proto,
   nixosTests,
   testers,
 
@@ -88,7 +89,6 @@ let
         libliftoff
         libdisplay-info
         libGL
-        libcap
         libxkbcommon
         libgbm
         pixman
@@ -102,11 +102,17 @@ let
         libxcb-render-util
         libxcb-wm
       ]
+      ++ lib.optional stdenv.hostPlatform.isLinux libcap
+      ++ lib.optional stdenv.hostPlatform.isFreeBSD evdev-proto
       ++ lib.optional finalAttrs.enableXWayland xwayland
       ++ extraBuildInputs;
 
       mesonFlags = [
         (lib.mesonEnable "xwayland" finalAttrs.enableXWayland)
+      ]
+      # The other allocator, udmabuf, is a linux-specific API
+      ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
+        (lib.mesonOption "allocators" "gbm")
       ];
 
       postFixup = ''
@@ -138,7 +144,7 @@ let
         inherit (finalAttrs.src.meta) homepage;
         changelog = "https://gitlab.freedesktop.org/wlroots/wlroots/-/tags/${version}";
         license = lib.licenses.mit;
-        platforms = lib.platforms.linux;
+        platforms = lib.platforms.linux ++ lib.platforms.freebsd;
         maintainers = with lib.maintainers; [
           synthetica
           wineee
