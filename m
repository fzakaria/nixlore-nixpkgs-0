From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/35] lxqt.libfm-qt: drop unused 1.4.0 compatibility version
Date: Sun, 15 Nov 2026 19:55:42 +0000
Message-ID: <588718.patch.158da9aaa1ce@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/158da9aaa1cee790b12260b6645e757a2a697bbb
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No package references `libfm-qt_1_4` anymore, so drop the binding in
the LXQt scope along with the now-dead `version` parameter, per-version
hash map, the `cmake_minimum_required` patch that only applied to
1.4.0, and the `qtx11extras` argument that only the compat override
ever passed in.

No change in build output for `libfm-qt` itself.
---
 pkgs/desktops/lxqt/default.nix          |  5 -----
 pkgs/desktops/lxqt/libfm-qt/default.nix | 19 +++----------------
 2 files changed, 3 insertions(+), 21 deletions(-)

diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
index 311d2810647a..f59cead84c41 100644
--- a/pkgs/desktops/lxqt/default.nix
+++ b/pkgs/desktops/lxqt/default.nix
@@ -62,11 +62,6 @@ let
         version = "0.13.0";
         inherit (pkgs.libsForQt5) qtbase;
       };
-      libfm-qt_1_4 = callPackage ./libfm-qt {
-        version = "1.4.0";
-        lxqt-build-tools = lxqt-build-tools_0_13;
-        inherit (pkgs.libsForQt5) qttools qtx11extras;
-      };
 
       preRequisitePackages = [
         kdePackages.kwindowsystem # provides some QT plugins needed by lxqt-panel
diff --git a/pkgs/desktops/lxqt/libfm-qt/default.nix b/pkgs/desktops/lxqt/libfm-qt/default.nix
index bdc5968a40cb..7be5b47715e9 100644
--- a/pkgs/desktops/lxqt/libfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/libfm-qt/default.nix
@@ -15,24 +15,17 @@
   qttools,
   wrapQtAppsHook,
   gitUpdater,
-  version ? "2.4.0",
-  qtx11extras ? null,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfm-qt";
-  inherit version;
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "libfm-qt";
     tag = finalAttrs.version;
-    hash =
-      {
-        "1.4.0" = "sha256-QxPYSA7537K+/dRTxIYyg+Q/kj75rZOdzlUsmSdQcn4=";
-        "2.4.0" = "sha256-gfyskv/TpAdBES0+O1MrrkQqTDqtAGtDMIwv3NF7pnE=";
-      }
-      ."${finalAttrs.version}";
+    hash = "sha256-gfyskv/TpAdBES0+O1MrrkQqTDqtAGtDMIwv3NF7pnE=";
   };
 
   nativeBuildInputs = [
@@ -51,16 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     lxqt-menu-data
     menu-cache
-  ]
-  ++ (lib.optionals (lib.versionAtLeast "2.0.0" finalAttrs.version) [ qtx11extras ]);
+  ];
 
   passthru.updateScript = gitUpdater { };
 
-  postPatch = lib.optionalString (version == "1.4.0") ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.1.0 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
   meta = {
     homepage = "https://github.com/lxqt/libfm-qt";
     description = "Core library of PCManFM-Qt (Qt binding for libfm)";
