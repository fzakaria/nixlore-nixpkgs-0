From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] neovim-qt: build with qt6
Date: Tue, 02 Dec 2025 21:52:29 +0000
Message-ID: <467283.patch.ddfcbf34c55e@nixpkgs.nixlore.dev>
In-Reply-To: <467283@nixpkgs.nixlore.dev>
References: <467283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467283/commits/ddfcbf34c55e4647ddd973d6d3a117e1c3ae7559
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-qt-unwrapped/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix b/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
index 611204838fc0..13731f0b9f55 100644
--- a/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  libsForQt5,
+  qt6,
   fetchFromGitHub,
   cmake,
   doxygen,
@@ -24,12 +24,13 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DUSE_SYSTEM_MSGPACK=1"
     "-DENABLE_TESTS=0" # tests fail because xcb platform plugin is not found
+    "-DWITH_QT=Qt6"
   ];
 
   nativeBuildInputs = [
     cmake
     doxygen
-    libsForQt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
     (python3.withPackages (ps: [
       ps.jinja2
       ps.msgpack
@@ -38,8 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     neovim.unwrapped # only used to generate help tags at build time
-    libsForQt5.qtbase
-    libsForQt5.qtsvg
+    qt6.qtbase
+    qt6.qtsvg
     msgpack-c
   ];
 
