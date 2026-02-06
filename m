From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] signal-desktop: Use wrapElectronHook
Date: Fri, 06 Feb 2026 18:01:40 +0000
Message-ID: <487711.patch.e32b73dec8b6@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711/commits/e32b73dec8b69797fbfc6431ffe0b4347b054e49
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 6f3500f6e60e..1a77f08d0a44 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -8,7 +8,6 @@
   pnpmConfigHook,
   electron_41,
   python3,
-  makeWrapper,
   callPackage,
   fetchFromGitHub,
   fetchpatch,
@@ -102,7 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     pnpmConfigHook
     pnpm
-    makeWrapper
     python3
     jq
   ]
@@ -113,6 +111,10 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
   ];
 
+  buildInputs = [
+    electron.wrapElectronHook
+  ];
+
   patches = [
     # Custom fonts currently don't work on windows other than the main one,
     # which causes some of the text to look messed up. We want to include
@@ -268,6 +270,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  electronWrapperArgs = lib.optionalString (
+    commandLineArgs != ""
+  ) "--add-flags ${lib.escapeShellArg commandLineArgs}";
+
   installPhase = ''
     runHook preInstall
   ''
@@ -286,11 +292,6 @@ stdenv.mkDerivation (finalAttrs: {
     do
       install -Dm644 $icon $out/share/icons/hicolor/`basename ''${icon%.png}`/apps/signal-desktop.png
     done
-
-    makeWrapper '${lib.getExe electron}' "$out/bin/signal-desktop" \
-      --add-flags "$out/share/signal-desktop/app.asar" \
-      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
-      --add-flags ${lib.escapeShellArg commandLineArgs}
   ''
   + ''
     runHook postInstall
