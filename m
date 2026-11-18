From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] widelands: modernise to finalAttrs, strictDeps, and __structuredAttrs
Date: Wed, 18 Nov 2026 23:24:35 +0000
Message-ID: <590150.patch.5c1e80aef109@nixpkgs.nixlore.dev>
In-Reply-To: <590150@nixpkgs.nixlore.dev>
References: <590150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590150/commits/5c1e80aef10946e20c31b3d11ce802a2ea6957cf
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to `finalAttrs` and `tag`/`hash`, enable `strictDeps = true`
(moving `python3` to `nativeBuildInputs`) and `__structuredAttrs = true`,
replace `--replace` with `--replace-fail`, and drop unused `fetchpatch`.

Assisted-by: Google Antigravity (Gemini 4 Carbon)
---
 pkgs/by-name/wi/widelands/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wi/widelands/package.nix b/pkgs/by-name/wi/widelands/package.nix
index 3e782e6b107f..a567c636b01c 100644
--- a/pkgs/by-name/wi/widelands/package.nix
+++ b/pkgs/by-name/wi/widelands/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config, # needed to find minizip
   SDL2,
   SDL2_image,
@@ -32,20 +31,20 @@ let
   lua = lua5_2_compat;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "widelands";
   version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "widelands";
     repo = "widelands";
-    rev = "v${version}";
-    sha256 = "sha256-nNciOfE9fqd1CfljrELy2/I7+o1BLcpdngE3XGPQaSk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nNciOfE9fqd1CfljrELy2/I7+o1BLcpdngE3XGPQaSk=";
   };
 
   postPatch = ''
     substituteInPlace xdg/org.widelands.Widelands.desktop \
-      --replace 'Exec=widelands' "Exec=$out/bin/widelands"
+      --replace-fail 'Exec=widelands' "Exec=$out/bin/widelands"
   '';
 
   cmakeFlags = [
@@ -63,8 +62,11 @@ stdenv.mkDerivation rec {
     graphviz
     installShellFiles
     pkg-config
+    python3
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
   enableParallelBuilding = true;
 
   buildInputs = [
@@ -78,7 +80,6 @@ stdenv.mkDerivation rec {
     icu
     libpng
     lua
-    python3
     zlib
     minizip
     asio
@@ -108,7 +109,7 @@ stdenv.mkDerivation rec {
       Settlers II". It has a single player campaign mode, as well as a networked
       multiplayer mode.
     '';
-    changelog = "https://github.com/widelands/widelands/releases/tag/v${version}";
+    changelog = "https://github.com/widelands/widelands/releases/tag/v${finalAttrs.version}";
     mainProgram = "widelands";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
@@ -118,4 +119,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     hydraPlatforms = [ ];
   };
-}
+})
