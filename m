From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pegasus-frontend: modernize
Date: Thu, 15 Oct 2026 00:05:57 +0000
Message-ID: <574196.patch.bbb723ffa1e3@nixpkgs.nixlore.dev>
In-Reply-To: <574196@nixpkgs.nixlore.dev>
References: <574196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574196/commits/bbb723ffa1e377ee9d645bfc28ca35ea9b3d09c8
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pegasus-frontend/package.nix | 42 ++++++++++----------
 1 file changed, 20 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/pe/pegasus-frontend/package.nix b/pkgs/by-name/pe/pegasus-frontend/package.nix
index 333d42ef2bee..b822644b03ec 100644
--- a/pkgs/by-name/pe/pegasus-frontend/package.nix
+++ b/pkgs/by-name/pe/pegasus-frontend/package.nix
@@ -1,24 +1,27 @@
 {
   lib,
-  fetchFromGitHub,
   stdenv,
-  cmake,
+  fetchFromGitHub,
   SDL2,
-  sqlite,
+  cmake,
   libsForQt5,
+  sqlite,
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pegasus-frontend";
   version = "0-unstable-2026-10-02";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "pegasus-frontend";
     rev = "5d58223e58f84afb31d5d14a67438841b981a6fa";
-    fetchSubmodules = true;
     hash = "sha256-KfwDt8XhMRF+rnoVClHBIIXE7qG4+ItumlAI73poHLo=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
@@ -27,27 +30,21 @@ stdenv.mkDerivation {
     libsForQt5.wrapQtAppsHook
   ];
 
-  buildInputs =
-    (with libsForQt5; [
-      qtbase
-      qtmultimedia
-      qtsvg
-      qtgraphicaleffects
-      qtx11extras
-      qtimageformats # required for additional image formats like webp
-    ])
-    ++ [
-      sqlite
-      SDL2
-    ];
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtgraphicaleffects
+    libsForQt5.qtimageformats # required for additional image formats like webp
+    libsForQt5.qtmultimedia
+    libsForQt5.qtsvg
+    libsForQt5.qtwayland
+    SDL2
+    sqlite
+  ];
 
   passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-  __structuredAttrs = true;
-  strictDeps = true;
 
   meta = {
     description = "Cross platform, customizable graphical frontend for launching emulators and managing your game collection";
-    mainProgram = "pegasus-fe";
     homepage = "https://pegasus-frontend.org/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
@@ -56,5 +53,6 @@ stdenv.mkDerivation {
       xelacodes
     ];
     platforms = lib.platforms.linux;
+    mainProgram = "pegasus-fe";
   };
-}
+})
