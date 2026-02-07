From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qt6Packages.waylib: drop
Date: Sat, 07 Feb 2026 04:48:31 +0000
Message-ID: <487841.patch.0ba918e29914@nixpkgs.nixlore.dev>
In-Reply-To: <487841@nixpkgs.nixlore.dev>
References: <487841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487841/commits/0ba918e29914b264ddc3793bf25620a6fa58c4db
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/waylib/default.nix | 74 -------------------
 pkgs/top-level/qt6-packages.nix               |  2 -
 2 files changed, 76 deletions(-)
 delete mode 100644 pkgs/development/libraries/waylib/default.nix

diff --git a/pkgs/development/libraries/waylib/default.nix b/pkgs/development/libraries/waylib/default.nix
deleted file mode 100644
index b6cb99025d64..000000000000
--- a/pkgs/development/libraries/waylib/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  wayland-scanner,
-  wrapQtAppsHook,
-  qtbase,
-  qtdeclarative,
-  qwlroots,
-  wayland,
-  wayland-protocols,
-  wlr-protocols,
-  pixman,
-  libdrm,
-  libinput,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "waylib";
-  version = "0.6.14";
-
-  src = fetchFromGitHub {
-    owner = "vioken";
-    repo = "waylib";
-    rev = finalAttrs.version;
-    hash = "sha256-Yp7j1L+b41pmLWhxYN4M9W8OjXA31za3Ufp/iE3U/vM=";
-  };
-
-  depsBuildBuild = [
-    # To find wayland-scanner
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    qtbase
-    qtdeclarative
-    qwlroots
-    wayland
-    wayland-protocols
-    wlr-protocols
-    pixman
-    libdrm
-    libinput
-  ];
-
-  strictDeps = true;
-
-  dontWrapQtApps = true;
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  meta = {
-    description = "Wrapper for wlroots based on Qt";
-    homepage = "https://github.com/vioken/waylib";
-    license = with lib.licenses; [
-      gpl3Only
-      lgpl3Only
-      asl20
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ wineee ];
-  };
-})
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 42d87e0f4d62..89380eaddb64 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -149,8 +149,6 @@ makeScopeWithSplicing' {
 
       timed = callPackage ../applications/system/timed { };
 
-      waylib = callPackage ../development/libraries/waylib { };
-
       wayqt = callPackage ../development/libraries/wayqt { };
     }
   );
