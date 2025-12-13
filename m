From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xf86-input-mouse: 1.9.5 -> 2.0.0
Date: Sat, 13 Dec 2025 03:48:50 +0000
Message-ID: <470343.patch.3ffa7005a9c6@nixpkgs.nixlore.dev>
In-Reply-To: <470343@nixpkgs.nixlore.dev>
References: <470343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470343/commits/3ffa7005a9c68ba3e637ff5e16c4d78b50f73c70
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this update drops linux support, however it still supports various other unixes

pkgsCross.x86_64-freebsd.xf86-input-mouse successfully builds on x86_64-linux
---
 pkgs/by-name/xf/xf86-input-mouse/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xf/xf86-input-mouse/package.nix b/pkgs/by-name/xf/xf86-input-mouse/package.nix
index 136340c56cc5..4afdfd6bc0c7 100644
--- a/pkgs/by-name/xf/xf86-input-mouse/package.nix
+++ b/pkgs/by-name/xf/xf86-input-mouse/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xf86-input-mouse";
-  version = "1.9.5";
+  version = "2.0.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "driver";
     repo = "xf86-input-mouse";
     tag = "xf86-input-mouse-${finalAttrs.version}";
-    hash = "sha256-vxdzLn9sclIYmPKw7vRa4oQJYmQV98WMfIjkMRosr/w=";
+    hash = "sha256-qPP0u7k1g30vw4A1c0fuVbQ9HHovTqWy8OAQ8uMGGg0=";
   };
 
   strictDeps = true;
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    util-macros
     xorgproto
     xorg-server
   ];
@@ -57,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = [ ];
     pkgConfigModules = [ "xorg-mouse" ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin; # never worked: https://hydra.nixos.org/job/nixpkgs/trunk/xorg.xf86inputmouse.x86_64-darwin
+    # platforms according to the readme
+    platforms = with lib.platforms; freebsd ++ netbsd ++ openbsd ++ illumos;
   };
 })
