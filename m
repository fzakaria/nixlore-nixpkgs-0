From: "onatustun" <git@onatustun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprmon: 0.0.14 -> 0.0.15
Date: Mon, 20 Apr 2026 05:25:05 +0000
Message-ID: <511646.patch.b24db7236d7b@nixpkgs.nixlore.dev>
In-Reply-To: <511646@nixpkgs.nixlore.dev>
References: <511646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511646/commits/b24db7236d7b5b78c35b84f8cf4db8c9270f5ffb
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2530d3e397e5aa1bc8a92f10048581adad07ed5)
---
 pkgs/by-name/hy/hyprmon/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/hy/hyprmon/package.nix b/pkgs/by-name/hy/hyprmon/package.nix
index d2a7bbdacddb..2c327def665d 100644
--- a/pkgs/by-name/hy/hyprmon/package.nix
+++ b/pkgs/by-name/hy/hyprmon/package.nix
@@ -1,21 +1,20 @@
 {
   lib,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
 }:
-
-buildGoModule rec {
+buildGo126Module (finalAttrs: {
   pname = "hyprmon";
-  version = "0.0.12";
+  version = "0.0.15";
 
   src = fetchFromGitHub {
     owner = "erans";
     repo = "hyprmon";
-    rev = "v${version}";
-    hash = "sha256-jZUtdOMmpd75CyjaXdrqXcYxcQ9q7G2YGBHoUUvycX8=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-dcjEnxSQwXUPJ44gj7pVPQtZUkBXbqLvQgmhYvANz8o=";
   };
 
-  vendorHash = "sha256-THfdsr8jSvbcV1C2C2IJNvjeeonSZDfmCo6Ws2WreBA=";
+  vendorHash = "sha256-n4RZxpsrlSUD3B/GLVoM2CPckvDkbyaMyg6h4QNbuH0=";
 
   meta = {
     description = "TUI monitor configuration tool for Hyprland with visual layout, drag-and-drop, and profile management";
@@ -25,4 +24,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ onatustun ];
     mainProgram = "hyprmon";
   };
-}
+})
