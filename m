From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/35] lxqt.libqtxdg: drop unused 3.12.0 compatibility version
Date: Sun, 15 Nov 2026 19:55:40 +0000
Message-ID: <588718.patch.8221244c41de@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/8221244c41de103d657d51fae27582097ed57acd
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No package references `libqtxdg_3_12` anymore, so drop the binding in
the LXQt scope along with the now-dead `version` parameter, per-version
hash map, and the `cmake_minimum_required` patch that only applied to
3.12.0.

No change in build output for `libqtxdg` itself.
---
 pkgs/desktops/lxqt/default.nix          |  5 -----
 pkgs/desktops/lxqt/libqtxdg/default.nix | 15 ++-------------
 2 files changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
index 44073196f004..b76e4a036705 100644
--- a/pkgs/desktops/lxqt/default.nix
+++ b/pkgs/desktops/lxqt/default.nix
@@ -62,11 +62,6 @@ let
         version = "0.13.0";
         inherit (pkgs.libsForQt5) qtbase;
       };
-      libqtxdg_3_12 = callPackage ./libqtxdg {
-        version = "3.12.0";
-        lxqt-build-tools = lxqt-build-tools_0_13;
-        inherit (pkgs.libsForQt5) qtbase qtsvg;
-      };
       libfm-qt_1_4 = callPackage ./libfm-qt {
         version = "1.4.0";
         lxqt-build-tools = lxqt-build-tools_0_13;
diff --git a/pkgs/desktops/lxqt/libqtxdg/default.nix b/pkgs/desktops/lxqt/libqtxdg/default.nix
index 56cfbdaf9a45..b016c8ac1d7e 100644
--- a/pkgs/desktops/lxqt/libqtxdg/default.nix
+++ b/pkgs/desktops/lxqt/libqtxdg/default.nix
@@ -8,23 +8,17 @@
   lxqt-build-tools,
   wrapQtAppsHook,
   gitUpdater,
-  version ? "4.4.0",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libqtxdg";
-  inherit version;
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "libqtxdg";
     tag = finalAttrs.version;
-    hash =
-      {
-        "3.12.0" = "sha256-y+3noaHubZnwUUs8vbMVvZPk+6Fhv37QXUb//reedCU=";
-        "4.4.0" = "sha256-9Hj5RnPWtqRkzhrAuXoHnMAQloFbnF/8koPT8ExfSAs=";
-      }
-      ."${finalAttrs.version}";
+    hash = "sha256-9Hj5RnPWtqRkzhrAuXoHnMAQloFbnF/8koPT8ExfSAs=";
   };
 
   nativeBuildInputs = [
@@ -46,11 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
-  postPatch = lib.optionalString (version == "3.12.0") ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.1.0 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
   passthru.updateScript = gitUpdater { };
 
   meta = {
