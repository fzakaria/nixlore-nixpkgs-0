From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: 0.20.2-Beta -> 0.20.3-Beta
Date: Fri, 20 Mar 2026 06:04:46 +0000
Message-ID: <501530.patch.3d925fb8a6ff@nixpkgs.nixlore.dev>
In-Reply-To: <501530@nixpkgs.nixlore.dev>
References: <501530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501530/commits/3d925fb8a6ffa5eb1b6dc2b3dfd32fe82c028629
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bump aerospace from 0.20.2-Beta to 0.20.3-Beta
- Add `kaynetik` as co-maintainer

- Floating windows no longer appear off screen when moved between monitors
- Fix bug where floating windows could get stuck in a corner (#1987, #1875)
- Updated codesign certificate (AeroSpace will re-request accessibility permission)

Tested on macOS Darwin (the only supported platform).

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/ae/aerospace/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index 7afc40c5d3f5..872fa08a9eb6 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -9,7 +9,7 @@
 
 let
   appName = "AeroSpace.app";
-  version = "0.20.2-Beta";
+  version = "0.20.3-Beta";
 in
 stdenv.mkDerivation {
   pname = "aerospace";
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
-    sha256 = "sha256-PyWHtM38XPNkkEZ0kACPia0doR46FRpmSoNdsOhU4uw=";
+    sha256 = "sha256-wrBcslp1W/lOmudMcW+SREL9LZY+wTwidh6Hot5ShGE=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -55,7 +55,10 @@ stdenv.mkDerivation {
     homepage = "https://github.com/nikitabobko/AeroSpace";
     description = "i3-like tiling window manager for macOS";
     platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ alexandru0-dev ];
+    maintainers = with lib.maintainers; [
+      alexandru0-dev
+      kaynetik
+    ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
