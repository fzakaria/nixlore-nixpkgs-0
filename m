From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroic-unwrapped: 2.22.1 -> 2.22.3; add updateScript, drop upstreamed patch
Date: Tue, 15 Sep 2026 16:44:45 +0000
Message-ID: <563635.patch.f054e65fa652@nixpkgs.nixlore.dev>
In-Reply-To: <563635@nixpkgs.nixlore.dev>
References: <563635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563635/commits/f054e65fa652dd9ff110dc52d5cf54824fc72df0
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../heroic-unwrapped/fix-non-steam-shortcuts.patch | 13 -------------
 pkgs/by-name/he/heroic-unwrapped/package.nix       | 14 +++++---------
 2 files changed, 5 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch

diff --git a/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch b/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch
deleted file mode 100644
index 2c771441ca8a..000000000000
--- a/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts b/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts
-index 28c917ce..f3b09c55 100644
---- a/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts
-+++ b/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts
-@@ -255,7 +255,7 @@ async function addNonSteamGame(game: Game): Promise<boolean> {
-     // add new Entry
-     const newEntry = {} as ShortcutEntry
-     newEntry.AppName = gameInfo.title
--    newEntry.Exe = `"${app.getPath('exe')}"`
-+    newEntry.Exe = `"heroic"`
-     newEntry.StartDir = `"${process.cwd()}"`
- 
-     if (isFlatpak) {
diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index 397ce98563be..9f792c422df3 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -3,6 +3,7 @@
   callPackage,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
   # Pinned, because our FODs are not guaranteed to be stable between major versions.
   pnpm_10,
   fetchPnpmDeps,
@@ -30,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "heroic-unwrapped";
-  version = "2.22.1";
+  version = "2.22.3";
 
   src = fetchFromGitHub {
     owner = "Heroic-Games-Launcher";
     repo = "HeroicGamesLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CpbCXmvfwXT16ZG/6fwPWSjBwK02ykJ/GuZk1VcW+tU=";
+    hash = "sha256-gXG0ojLIT28aAYXhpMmR9Oksmdfidr4m6M7PDJWwa1c=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -44,11 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
       pname
       version
       src
-      patches
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-NrglT9vtDMAYXmZ4G3vifvLXu1yS6xbp+cqE6B6vQFc=";
+    hash = "sha256-oY59X+Ma23fmw6K6/PuHCn5Jj4xFPLq5vJRVIzrpUrM=";
   };
 
   nativeBuildInputs = [
@@ -59,11 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  patches = [
-    # Make Heroic create Steam shortcuts (to non-steam games) with the correct path to heroic.
-    ./fix-non-steam-shortcuts.patch
-  ];
-
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   buildPhase = ''
@@ -133,6 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit epic-integration;
+    updateScript = nix-update-script { };
   };
 
   meta = {
