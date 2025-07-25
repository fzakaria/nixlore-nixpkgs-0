From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] equibop: 2.1.4 -> 2.1.5
Date: Fri, 25 Jul 2025 03:15:54 +0000
Message-ID: <428217.patch.f6170e11983c@nixpkgs.nixlore.dev>
In-Reply-To: <428217@nixpkgs.nixlore.dev>
References: <428217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428217/commits/f6170e11983c999662127bcae9387646b147371c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/eq/equibop/disable_update_checking.patch |  9 ++++-----
 pkgs/by-name/eq/equibop/package.nix                  | 12 ++++++------
 pkgs/by-name/eq/equibop/use_system_equicord.patch    |  4 ++--
 3 files changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/eq/equibop/disable_update_checking.patch b/pkgs/by-name/eq/equibop/disable_update_checking.patch
index 6b2a9a4cb577..c074a821e463 100644
--- a/pkgs/by-name/eq/equibop/disable_update_checking.patch
+++ b/pkgs/by-name/eq/equibop/disable_update_checking.patch
@@ -2,15 +2,14 @@ diff --git i/src/main/index.ts w/src/main/index.ts
 index 23ea0d6..1ef465f 100644
 --- i/src/main/index.ts
 +++ w/src/main/index.ts
-@@ -32,7 +32,9 @@ if (process.platform === "linux") {
- if (IS_DEV) {
-     require("source-map-support").install();
- } else {
+@@ -22,7 +22,9 @@ import { isDeckGameMode } from "./utils/steamOS";
+ 
+ if (!IS_DEV) {
 -    autoUpdater.checkForUpdatesAndNotify();
 +    console.log("Update checking is disabled. Skipping...");
 +    // autoUpdater.checkForUpdatesAndNotify();
 +
  }
  
- // Make the Vencord files use our DATA_DIR
+ console.log("Equibop v" + app.getVersion());
 
diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
index 56c6f5540c0d..d13e39f570c6 100644
--- a/pkgs/by-name/eq/equibop/package.nix
+++ b/pkgs/by-name/eq/equibop/package.nix
@@ -12,7 +12,7 @@
   pipewire,
   libpulseaudio,
   autoPatchelfHook,
-  pnpm_9,
+  pnpm_10,
   nodejs,
   nix-update-script,
   withTTS ? true,
@@ -23,16 +23,16 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "equibop";
-  version = "2.1.4";
+  version = "2.1.5";
 
   src = fetchFromGitHub {
     owner = "Equicord";
     repo = "Equibop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y5q3shwmMjXlMaLWfxjN164uM8hSbWymsHIIJxM82Nk=";
+    hash = "sha256-uod94pP261Alq+dby+/diiLT0KFjXswVapwXYAAAkbs=";
   };
 
-  pnpmDeps = pnpm_9.fetchDeps {
+  pnpmDeps = pnpm_10.fetchDeps {
     inherit (finalAttrs)
       pname
       version
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
       patches
       ;
     fetcherVersion = 1;
-    hash = "sha256-laTyxRh54x3iopGVgoFtcgaV7R6IKux1O/+tzGEy0Fg=";
+    hash = "sha256-0UNScJAdpcMOcBHGGG+SeGQon89qLXTCNmaxEswNFBI=";
   };
 
   nativeBuildInputs = [
     nodejs
-    pnpm_9.configHook
+    pnpm_10.configHook
     # XXX: Equibop *does not* ship venmic as a prebuilt node module. The package
     # seems to build with or without this hook, but I (NotAShelf) don't have the
     # time to test the consequences of removing this hook. Please open a pull
diff --git a/pkgs/by-name/eq/equibop/use_system_equicord.patch b/pkgs/by-name/eq/equibop/use_system_equicord.patch
index 3321b72bb5e2..3401e10ba331 100644
--- a/pkgs/by-name/eq/equibop/use_system_equicord.patch
+++ b/pkgs/by-name/eq/equibop/use_system_equicord.patch
@@ -2,13 +2,13 @@ diff --git i/src/main/constants.ts w/src/main/constants.ts
 index afb171f..c6a014e 100644
 --- i/src/main/constants.ts
 +++ w/src/main/constants.ts
-@@ -47,10 +47,7 @@ export const VENCORD_THEMES_DIR = join(DATA_DIR, "themes");
+@@ -30,10 +30,7 @@ export const VENCORD_THEMES_DIR = join(DATA_DIR, "themes");
  
  // needs to be inline require because of circular dependency
  // as otherwise "DATA_DIR" (which is used by ./settings) will be uninitialised
 -export const VENCORD_DIR = (() => {
 -    const { State } = require("./settings") as typeof import("./settings");
--    return State.store.vencordDir ? join(State.store.vencordDir, "equibop") : join(SESSION_DATA_DIR, "equicord.asar");
+-    return State.store.equicordDir ? join(State.store.equicordDir, "equibop") : join(SESSION_DATA_DIR, "equicord.asar");
 -})();
 +export const VENCORD_DIR = "@equicord@";
  
