From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/35] lxqt.qtermwidget: drop unused 1.4.0 compatibility version
Date: Sun, 15 Nov 2026 19:55:41 +0000
Message-ID: <588718.patch.d161c7acdc1e@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/d161c7acdc1eac00367012b4c43920b5e1bd3c1c
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No package references `qtermwidget_1_4` anymore, so drop the binding in
the LXQt scope along with the now-dead `version` parameter,
per-version hash map, and the `cmake_minimum_required` patch that only
applied to 1.4.0.

No change in build output for `qtermwidget` itself.
---
 pkgs/desktops/lxqt/default.nix             |  5 -----
 pkgs/desktops/lxqt/qtermwidget/default.nix | 21 +++++----------------
 2 files changed, 5 insertions(+), 21 deletions(-)

diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
index b76e4a036705..311d2810647a 100644
--- a/pkgs/desktops/lxqt/default.nix
+++ b/pkgs/desktops/lxqt/default.nix
@@ -67,11 +67,6 @@ let
         lxqt-build-tools = lxqt-build-tools_0_13;
         inherit (pkgs.libsForQt5) qttools qtx11extras;
       };
-      qtermwidget_1_4 = callPackage ./qtermwidget {
-        version = "1.4.0";
-        lxqt-build-tools = lxqt-build-tools_0_13;
-        inherit (pkgs.libsForQt5) qtbase qttools;
-      };
 
       preRequisitePackages = [
         kdePackages.kwindowsystem # provides some QT plugins needed by lxqt-panel
diff --git a/pkgs/desktops/lxqt/qtermwidget/default.nix b/pkgs/desktops/lxqt/qtermwidget/default.nix
index b75c7ba4faf1..d17b21ecc534 100644
--- a/pkgs/desktops/lxqt/qtermwidget/default.nix
+++ b/pkgs/desktops/lxqt/qtermwidget/default.nix
@@ -8,23 +8,17 @@
   lxqt-build-tools,
   wrapQtAppsHook,
   gitUpdater,
-  version ? "2.4.0",
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qtermwidget";
-  inherit version;
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "qtermwidget";
-    rev = version;
-    hash =
-      {
-        "1.4.0" = "sha256-wYUOqAiBjnupX1ITbFMw7sAk42V37yDz9SrjVhE4FgU=";
-        "2.4.0" = "sha256-fTE39goab0md0koS28gRiQgnEumtR5/vTKgpM/wuCrk=";
-      }
-      ."${version}";
+    rev = finalAttrs.version;
+    hash = "sha256-fTE39goab0md0koS28gRiQgnEumtR5/vTKgpM/wuCrk=";
   };
 
   nativeBuildInputs = [
@@ -40,11 +34,6 @@ stdenv.mkDerivation {
 
   passthru.updateScript = gitUpdater { };
 
-  postPatch = lib.optionalString (version == "1.4.0") ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.1.0 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/lxqt/qtermwidget";
@@ -53,4 +42,4 @@ stdenv.mkDerivation {
     platforms = with lib.platforms; unix;
     teams = [ lib.teams.lxqt ];
   };
-}
+})
