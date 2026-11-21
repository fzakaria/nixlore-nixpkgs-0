From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freedink: fix update script
Date: Sat, 21 Nov 2026 20:36:54 +0000
Message-ID: <591456.patch.e7c8851d7cdc@nixpkgs.nixlore.dev>
In-Reply-To: <591456@nixpkgs.nixlore.dev>
References: <591456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591456/commits/e7c8851d7cdc1206e22c767c522af06f70dce17e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fr/freedink/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
index d323139bfb34..ff9e6ce7a7e1 100644
--- a/pkgs/by-name/fr/freedink/package.nix
+++ b/pkgs/by-name/fr/freedink/package.nix
@@ -2,6 +2,7 @@
   autoreconfHook,
   cxxtest,
   desktopToDarwinBundle,
+  directoryListingUpdater,
   fetchurl,
   fontconfig,
   gettext,
@@ -9,7 +10,6 @@
   help2man,
   intltool,
   lib,
-  nix-update-script,
   pkg-config,
   SDL2,
   SDL2_gfx,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     # Data rarely changes, so not covered by update-script
-    updateScript = nix-update-script { };
+    updateScript = directoryListingUpdater { url = "https://ftp.gnu.org/gnu/freedink/"; };
     inherit data;
   };
 
