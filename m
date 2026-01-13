From: "Thomas Bertels" <3265870+tbertels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamcontroller: Add updateScript
Date: Tue, 13 Jan 2026 15:19:28 +0000
Message-ID: <479718.patch.3d9f265b4105@nixpkgs.nixlore.dev>
In-Reply-To: <479718@nixpkgs.nixlore.dev>
References: <479718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479718/commits/3d9f265b41055a43d1cb3500b8aaada943c5aafc
X-GitHub-Login: tbertels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/streamcontroller/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
index fba6d917c05d..a1801bcd1cb2 100644
--- a/pkgs/by-name/st/streamcontroller/package.nix
+++ b/pkgs/by-name/st/streamcontroller/package.nix
@@ -15,21 +15,17 @@
   xdg-desktop-portal-gtk,
   kdotool,
   udevCheckHook,
+  gitUpdater,
 }:
-let
-  # We have to hardcode revision because upstream often create multiple releases for the same version number.
-  # This is the commit hash that maps to 1.5.0-beta.12 released on 2025-10-11
-  rev = "73b7632ff2977d05763acd56e53bdc7a37d30c0c";
-in
-stdenv.mkDerivation {
-  pname = "streamcontroller";
 
+stdenv.mkDerivation (finalAttrs: {
+  pname = "streamcontroller";
   version = "1.5.0-beta.12";
 
   src = fetchFromGitHub {
-    repo = "StreamController";
     owner = "StreamController";
-    inherit rev;
+    repo = "StreamController";
+    rev = finalAttrs.version;
     hash = "sha256-6H0FPkvjKSfso1+E0JwseOnubDXwYys0RVBbyaGCXw0=";
   };
 
@@ -198,6 +194,8 @@ stdenv.mkDerivation {
 
   doInstallCheck = true;
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "Elegant Linux app for the Elgato Stream Deck with support for plugins";
     homepage = "https://core447.com/";
@@ -206,4 +204,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ sifmelcara ];
     platforms = lib.platforms.linux;
   };
-}
+})
