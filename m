From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] heroic{,-unwrapped}: 2.22.0 -> 2.22.1; use nixpkgs legendary-gl
Date: Sun, 09 Aug 2026 15:19:20 +0000
Message-ID: <550824.patch.f0afd34d132c@nixpkgs.nixlore.dev>
In-Reply-To: <550824@nixpkgs.nixlore.dev>
References: <550824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550824/commits/f0afd34d132c7ea396141ee0ee6493b5ae1a3d8e
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/tag/v2.22.1
Diff:
https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/compare/v2.22.0...v2.22.1

pin electron version
use nixpkgs `legendary-gl`

Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
---
 .../fix-non-steam-shortcuts.patch             |  6 +--
 .../by-name/he/heroic-unwrapped/legendary.nix | 45 -------------------
 pkgs/by-name/he/heroic-unwrapped/package.nix  | 15 ++++---
 3 files changed, 11 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/he/heroic-unwrapped/legendary.nix

diff --git a/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch b/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch
index 7b46473245f7..2c771441ca8a 100644
--- a/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch
+++ b/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch
@@ -1,11 +1,11 @@
 diff --git a/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts b/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts
-index ebef6aa4..c8bd853d 100644
+index 28c917ce..f3b09c55 100644
 --- a/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts
 +++ b/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts
-@@ -252,7 +252,7 @@ async function addNonSteamGame(props: {
+@@ -255,7 +255,7 @@ async function addNonSteamGame(game: Game): Promise<boolean> {
      // add new Entry
      const newEntry = {} as ShortcutEntry
-     newEntry.AppName = props.gameInfo.title
+     newEntry.AppName = gameInfo.title
 -    newEntry.Exe = `"${app.getPath('exe')}"`
 +    newEntry.Exe = `"heroic"`
      newEntry.StartDir = `"${process.cwd()}"`
diff --git a/pkgs/by-name/he/heroic-unwrapped/legendary.nix b/pkgs/by-name/he/heroic-unwrapped/legendary.nix
deleted file mode 100644
index 2f968468aeba..000000000000
--- a/pkgs/by-name/he/heroic-unwrapped/legendary.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  gitUpdater,
-  fetchFromGitHub,
-  python3Packages,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "legendary-heroic";
-  version = "0.20.43";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Heroic-Games-Launcher";
-    repo = "legendary";
-    tag = finalAttrs.version;
-    hash = "sha256-EQBrj+GOmVD0ZEArOk1Me4LLKbs6Ezl1lTzD0k5uUsQ=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  dependencies = with python3Packages; [
-    requests
-    requests-futures
-    filelock
-    pycryptodomex
-  ];
-
-  pythonImportsCheck = [ "legendary" ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    description = "Free and open-source Epic Games Launcher alternative";
-    longDescription = ''
-      This is the Heroic Games Launcher's fork of legendary.
-    '';
-    homepage = "https://github.com/Heroic-Games-Launcher/legendary";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-    mainProgram = "legendary";
-  };
-})
diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index 8f0bdf3cbe88..397ce98563be 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -12,9 +12,10 @@
   makeWrapper,
   # Electron updates can break Heroic, so try to use same version as upstream.
   # If the used electron version is higher than upstream's then the node-abi package might need to be updated
-  electron,
+  electron_43,
   vulkan-helper,
   gogdl,
+  legendary-gl,
   nile,
   comet-gog_heroic,
   umu-launcher,
@@ -22,20 +23,20 @@
 
 let
   pnpm = pnpm_10;
+  electron = electron_43;
 
-  legendary = callPackage ./legendary.nix { };
   epic-integration = callPackage ./epic-integration.nix { };
   comet-gog = comet-gog_heroic;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "heroic-unwrapped";
-  version = "2.22.0";
+  version = "2.22.1";
 
   src = fetchFromGitHub {
     owner = "Heroic-Games-Launcher";
     repo = "HeroicGamesLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RDJDeL5exEzF2BhEWoiXWsTpV5hytrB6RDoXV0mTWTw=";
+    hash = "sha256-CpbCXmvfwXT16ZG/6fwPWSjBwK02ykJ/GuZk1VcW+tU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -47,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-lPHL6pA39hvEtq5WkcAXfcY3a0VPseQL/nI+oEjIZeE=";
+    hash = "sha256-NrglT9vtDMAYXmZ4G3vifvLXu1yS6xbp+cqE6B6vQFc=";
   };
 
   nativeBuildInputs = [
@@ -96,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     ln -s \
       "${lib.getExe gogdl}" \
-      "${lib.getExe legendary}" \
+      "${lib.getExe legendary-gl}" \
       "${lib.getExe nile}" \
       "${lib.getExe comet-gog}" \
       "${lib.getExe vulkan-helper}" \
@@ -131,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    inherit epic-integration legendary;
+    inherit epic-integration;
   };
 
   meta = {
