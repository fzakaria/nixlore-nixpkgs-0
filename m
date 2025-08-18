From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brogue-ce: add configuration options for terminal/graphics and macOS
Date: Mon, 18 Aug 2025 18:57:56 +0000
Message-ID: <434795.patch.0d11da3bc2f4@nixpkgs.nixlore.dev>
In-Reply-To: <434795@nixpkgs.nixlore.dev>
References: <434795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434795/commits/0d11da3bc2f4f3e31002f113ebb1ad878b54fcd8
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exposes configuration options 'terminal' and 'graphics', with defaults (false, true respectively) to match existing behaviour

Moves SDL2 deps behind the 'graphics' flag and adds ncurses dep behind 'terminal' flag.

The respective make flags are applied to build for terminal/graphics.

In addition, brogue-ce is bundled into a macOS application when on darwin and graphics are enabled.
---
 pkgs/by-name/br/brogue-ce/package.nix | 31 +++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/br/brogue-ce/package.nix b/pkgs/by-name/br/brogue-ce/package.nix
index 72e06aab80be..fe1040e2b634 100644
--- a/pkgs/by-name/br/brogue-ce/package.nix
+++ b/pkgs/by-name/br/brogue-ce/package.nix
@@ -4,8 +4,13 @@
   fetchFromGitHub,
   makeDesktopItem,
   copyDesktopItems,
+
+  ncurses,
   SDL2,
   SDL2_image,
+
+  terminal ? false,
+  graphics ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,12 +33,25 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
   ];
 
-  buildInputs = [
-    SDL2
-    SDL2_image
+  buildInputs =
+    (lib.optionals graphics [
+      SDL2
+      SDL2_image
+    ])
+    ++ (lib.optionals terminal [
+      ncurses
+    ]);
+
+  makeFlags = [
+    "DATADIR=$(out)/opt/brogue-ce"
+    "TERMINAL=${if terminal then "YES" else "NO"}"
+    "GRAPHICS=${if graphics then "YES" else "NO"}"
+    "MAC_APP=${if stdenv.isDarwin then "YES" else "NO"}"
   ];
 
-  makeFlags = [ "DATADIR=$(out)/opt/brogue-ce" ];
+  postBuild = lib.optionalString (stdenv.isDarwin && graphics) ''
+    make Brogue.app $makeFlags
+  '';
 
   desktopItems = [
     (makeDesktopItem {
@@ -59,6 +77,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postInstall = lib.optionalString (stdenv.isDarwin && graphics) ''
+    mkdir -p $out/Applications
+    mv Brogue.app "$out/Applications/Brogue CE.app"
+  '';
+
   meta = with lib; {
     description = "Community-lead fork of the minimalist roguelike game Brogue";
     mainProgram = "brogue-ce";
