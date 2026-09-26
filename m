From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] blackbox-terminal: 0.14.0-unstable-2025-08-29 -> 0.15.2
Date: Sat, 26 Sep 2026 15:52:03 +0000
Message-ID: <567193.patch.aff101ea3931@nixpkgs.nixlore.dev>
In-Reply-To: <567193@nixpkgs.nixlore.dev>
References: <567193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567193/commits/aff101ea39313caa9ad800e710e112580785d149
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/raggesilver/blackbox/-/compare/9290c2feddc4415752afd1b03c82a1d82a6b3392...v0.15.2
---
 pkgs/by-name/bl/blackbox-terminal/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/bl/blackbox-terminal/package.nix b/pkgs/by-name/bl/blackbox-terminal/package.nix
index 88d9aa36fa1c..c4c547dca2c3 100644
--- a/pkgs/by-name/bl/blackbox-terminal/package.nix
+++ b/pkgs/by-name/bl/blackbox-terminal/package.nix
@@ -20,16 +20,16 @@
   wrapGAppsHook4,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "blackbox-terminal";
-  version = "0.14.0-unstable-2025-08-29";
+  version = "0.15.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "raggesilver";
     repo = "blackbox";
-    rev = "9290c2feddc4415752afd1b03c82a1d82a6b3392";
-    hash = "sha256-s1e9zS4ijsa3+zxlsdxlqTzR1Rnb4hxjwlqYEhtvy5g=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LcJKbvEwXv47F1UYF5IF7b5K5o0ols77Q+HY0gQMy2c=";
   };
 
   postPatch = ''
@@ -59,10 +59,6 @@ stdenv.mkDerivation {
     libgee
   ];
 
-  mesonFlags = [
-    (lib.mesonBool "blackbox_is_flatpak" false)
-  ];
-
   meta = {
     description = "Elegant and customizable terminal for GNOME";
     homepage = "https://gitlab.gnome.org/raggesilver/blackbox";
@@ -70,7 +66,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       chuangzhu
     ];
-    mainProgram = "blackbox";
+    mainProgram = "blackbox-terminal";
     platforms = lib.platforms.linux;
   };
-}
+})
