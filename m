From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/35] lxqt.libfm-qt: 2.4.0 -> 2.5.0
Date: Sun, 15 Nov 2026 19:55:46 +0000
Message-ID: <588718.patch.7f0f4b835bf9@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/7f0f4b835bf9c272ac83ba28bb4d17a430203fa5
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/libfm-qt/compare/2.4.0...2.5.0

Also removes the dependence `menu-cache`, which is not needed anymore.

Also removes `menu-cache` dependences `libfm` and `libfm-extra` from `lxqt/default.nix`.
---
 pkgs/desktops/lxqt/default.nix          | 3 ---
 pkgs/desktops/lxqt/libfm-qt/default.nix | 6 ++----
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
index f59cead84c41..f55995fe7307 100644
--- a/pkgs/desktops/lxqt/default.nix
+++ b/pkgs/desktops/lxqt/default.nix
@@ -66,9 +66,6 @@ let
       preRequisitePackages = [
         kdePackages.kwindowsystem # provides some QT plugins needed by lxqt-panel
         kdePackages.libkscreen # provides plugins for screen management software
-        pkgs.libfm
-        pkgs.libfm-extra
-        pkgs.menu-cache
         pkgs.openbox # default window manager
         kdePackages.qtsvg # provides QT plugins for svg icons
       ];
diff --git a/pkgs/desktops/lxqt/libfm-qt/default.nix b/pkgs/desktops/lxqt/libfm-qt/default.nix
index 7be5b47715e9..33a74a89bdc1 100644
--- a/pkgs/desktops/lxqt/libfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/libfm-qt/default.nix
@@ -10,7 +10,6 @@
   libxcb,
   lxqt-build-tools,
   lxqt-menu-data,
-  menu-cache,
   pkg-config,
   qttools,
   wrapQtAppsHook,
@@ -19,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfm-qt";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "libfm-qt";
     tag = finalAttrs.version;
-    hash = "sha256-gfyskv/TpAdBES0+O1MrrkQqTDqtAGtDMIwv3NF7pnE=";
+    hash = "sha256-mKn70TQt8/P94EVcHsLBansb0wQqWd4fIyDtI+STCpQ=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     libpthread-stubs
     libxcb
     lxqt-menu-data
-    menu-cache
   ];
 
   passthru.updateScript = gitUpdater { };
