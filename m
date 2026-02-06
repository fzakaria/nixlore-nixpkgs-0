From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/68] wl-kbptr: refactor
Date: Fri, 06 Feb 2026 21:30:39 +0000
Message-ID: <487760.patch.071b541b996d@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/071b541b996d65f7d71667e866ae02206d876154
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/wl/wl-kbptr/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wl/wl-kbptr/package.nix b/pkgs/by-name/wl/wl-kbptr/package.nix
index 99acf8635be1..11e58ed2b897 100644
--- a/pkgs/by-name/wl/wl-kbptr/package.nix
+++ b/pkgs/by-name/wl/wl-kbptr/package.nix
@@ -14,16 +14,14 @@
   wayland-protocols,
   wayland-scanner,
 }:
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "wl-kbptr";
   version = "0.4.1";
-in
-stdenv.mkDerivation {
-  inherit pname version;
+
   src = fetchFromGitHub {
     owner = "moverest";
     repo = "wl-kbptr";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Z0ECLxkJChGe2ggwFRuKJj+J6+KcTAlZclqdvBzZDzs=";
   };
 
@@ -56,7 +54,7 @@ stdenv.mkDerivation {
   meta = {
     homepage = "https://github.com/moverest/wl-kbptr";
     description = "Control the mouse pointer with the keyboard on Wayland";
-    changelog = "https://github.com/moverest/wl-kbptr/releases/tag/v${version}";
+    changelog = "https://github.com/moverest/wl-kbptr/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3;
     mainProgram = "wl-kbptr";
     maintainers = [
@@ -65,4 +63,4 @@ stdenv.mkDerivation {
     ];
     inherit (wayland.meta) platforms;
   };
-}
+})
