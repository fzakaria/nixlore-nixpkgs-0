From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfr: 0.14.1 -> 0.15.0
Date: Sun, 22 Nov 2026 02:00:00 +0000
Message-ID: <591558.patch.9f7e1235da55@nixpkgs.nixlore.dev>
In-Reply-To: <591558@nixpkgs.nixlore.dev>
References: <591558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591558/commits/9f7e1235da5541600d24cabac670c789e53a5cef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the tui feature since that is now an optional component.

Co-authored-by: Tom Herbers <mail@tomherbers.de>
---
 pkgs/by-name/xf/xfr/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xf/xfr/package.nix b/pkgs/by-name/xf/xfr/package.nix
index bf28459eb328..6e63d039d9c3 100644
--- a/pkgs/by-name/xf/xfr/package.nix
+++ b/pkgs/by-name/xf/xfr/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xfr";
-  version = "0.14.1";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "lance0";
     repo = "xfr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VjT8vxDaFZthe0TfhYfav9WzxIFjbMqbhILJMokw1rc=";
+    hash = "sha256-Is7hHLxRlyrkQORI7GpwWJzn5kLvg6Yq5eORvjBom30=";
   };
 
-  cargoHash = "sha256-lRmBdW42BuF+IkHsmd1fN1dHhYGuycCW2GuApG2MoeI=";
+  cargoHash = "sha256-EwR6edfCa0BHEwFriyWP5z1dDa5OhcavZ1pc9Mwvvzw=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -32,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = [
     "discovery"
+    "tui"
   ];
 
   checkFlags = [
