From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flare: support Darwin app bundles
Date: Tue, 19 May 2026 02:44:17 +0000
Message-ID: <521791.patch.4d64601676f4@nixpkgs.nixlore.dev>
In-Reply-To: <521791@nixpkgs.nixlore.dev>
References: <521791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521791/commits/4d64601676f4db68b1b3ce2a9ea8889bdd6666c7
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flare: support Darwin app bundles

Refactor Flare's package scripts for reuse and build a Darwin application bundle. Include the package maintainer metadata and updated scripting infrastructure.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/fl/flare/common.nix  | 13 +++++++++++++
 pkgs/by-name/fl/flare/engine.nix  | 21 +++++++++++----------
 pkgs/by-name/fl/flare/game.nix    | 19 ++++++++++---------
 pkgs/by-name/fl/flare/package.nix | 22 ++++++++++++++++------
 4 files changed, 50 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/fl/flare/common.nix

diff --git a/pkgs/by-name/fl/flare/common.nix b/pkgs/by-name/fl/flare/common.nix
new file mode 100644
index 000000000000..8b471ff3e54d
--- /dev/null
+++ b/pkgs/by-name/fl/flare/common.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  nix-update-script,
+}:
+{
+  version = "1.15";
+  maintainers = with lib.maintainers; [
+    aanderse
+    philocalyst
+    McSinyx
+  ];
+  updateScript = nix-update-script { };
+}
diff --git a/pkgs/by-name/fl/flare/engine.nix b/pkgs/by-name/fl/flare/engine.nix
index 95ce693768c4..1da7ec903a4a 100644
--- a/pkgs/by-name/fl/flare/engine.nix
+++ b/pkgs/by-name/fl/flare/engine.nix
@@ -2,17 +2,20 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   SDL2,
   SDL2_image,
   SDL2_mixer,
   SDL2_ttf,
+  nix-update-script,
 }:
 
+let
+  common = import ./common.nix { inherit lib nix-update-script; };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "flare-engine";
-  version = "1.15";
+  inherit (common) version;
 
   src = fetchFromGitHub {
     owner = "flareteam";
@@ -21,9 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-QwrSMkJE8dNIODlmdi1c6qgTULhJP9HEV8wI7k5vHAA=";
   };
 
-  patches = [
-    ./desktop.patch
-  ];
+  patches = [ ./desktop.patch ];
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
@@ -33,15 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_ttf
   ];
 
+  passthru = {
+    inherit (common) updateScript;
+  };
+
   meta = {
     description = "Free/Libre Action Roleplaying Engine";
     homepage = "https://github.com/flareteam/flare-engine";
-    maintainers = with lib.maintainers; [
-      aanderse
-      McSinyx
-      philocalyst
-    ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
+    inherit (common) maintainers;
   };
 })
diff --git a/pkgs/by-name/fl/flare/game.nix b/pkgs/by-name/fl/flare/game.nix
index d887d0d86717..ac2d371da6ce 100644
--- a/pkgs/by-name/fl/flare/game.nix
+++ b/pkgs/by-name/fl/flare/game.nix
@@ -2,13 +2,16 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
+  nix-update-script,
 }:
 
+let
+  common = import ./common.nix { inherit lib nix-update-script; };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "flare-game";
-  version = "1.15";
+  inherit (common) version;
 
   src = fetchFromGitHub {
     owner = "flareteam";
@@ -17,19 +20,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-IsVfP8wmrublAqoVix7gOA4u8CRmXdyNzagnaXyFsxc=";
   };
 
-  patches = [ ];
-
   nativeBuildInputs = [ cmake ];
 
+  passthru = {
+    inherit (common) updateScript;
+  };
+
   meta = {
     description = "Fantasy action RPG using the FLARE engine";
     homepage = "https://github.com/flareteam/flare-game";
-    maintainers = with lib.maintainers; [
-      aanderse
-      McSinyx
-      philocalyst
-    ];
     license = lib.licenses.cc-by-sa-30;
     platforms = lib.platforms.unix;
+    inherit (common) maintainers;
   };
 })
diff --git a/pkgs/by-name/fl/flare/package.nix b/pkgs/by-name/fl/flare/package.nix
index cd6b7b980c95..bb5d12729f5c 100644
--- a/pkgs/by-name/fl/flare/package.nix
+++ b/pkgs/by-name/fl/flare/package.nix
@@ -3,35 +3,45 @@
   buildEnv,
   callPackage,
   makeWrapper,
+  stdenv,
+  desktopToDarwinBundle,
+  nix-update-script,
 }:
 
+let
+  common = import ./common.nix { inherit lib nix-update-script; };
+in
 buildEnv {
   pname = "flare";
-  version = "1.15";
+  inherit (common) version;
 
   paths = [
     (callPackage ./engine.nix { })
     (callPackage ./game.nix { })
   ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
   postBuild = ''
     mkdir -p $out/bin
     makeWrapper $out/games/flare $out/bin/flare --chdir "$out/share/games/flare"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    convertDesktopFiles "$out"
   '';
 
   meta = {
     description = "Fantasy action RPG using the FLARE engine";
     mainProgram = "flare";
     homepage = "https://flarerpg.org/";
-    maintainers = with lib.maintainers; [
-      aanderse
-      McSinyx
-    ];
     license = [
       lib.licenses.gpl3
       lib.licenses.cc-by-sa-30
     ];
     platforms = lib.platforms.unix;
+    inherit (common) maintainers;
   };
 }
