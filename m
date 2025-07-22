From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ksnip: refactor package definitions and meta
Date: Tue, 22 Jul 2025 14:40:05 +0000
Message-ID: <427466.patch.ba283292220e@nixpkgs.nixlore.dev>
In-Reply-To: <427466@nixpkgs.nixlore.dev>
References: <427466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427466/commits/ba283292220e5b0bdefee32329a6a141fe2c4954
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/ksnip/package.nix | 41 ++++++++++++++-----------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ks/ksnip/package.nix b/pkgs/by-name/ks/ksnip/package.nix
index f56c9a537378..0359919131db 100644
--- a/pkgs/by-name/ks/ksnip/package.nix
+++ b/pkgs/by-name/ks/ksnip/package.nix
@@ -2,26 +2,20 @@
   stdenv,
   lib,
   cmake,
-  extra-cmake-modules,
   fetchFromGitHub,
   fetchpatch,
-  kcolorpicker,
-  kimageannotator,
-  wrapQtAppsHook,
-  qtsvg,
-  qttools,
-  qtx11extras,
+  libsForQt5,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ksnip";
   version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "ksnip";
     repo = "ksnip";
-    rev = "v${version}";
-    sha256 = "sha256-n7YwDXd73hyrzb6L8utZFuHh9HnjVtkU6CC4jfWPj/I=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n7YwDXd73hyrzb6L8utZFuHh9HnjVtkU6CC4jfWPj/I=";
   };
 
   patches = [
@@ -32,21 +26,24 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-    qttools
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+    ]
+    ++ (with libsForQt5; [
+      extra-cmake-modules
+      wrapQtAppsHook
+      qttools
+    ]);
 
-  buildInputs = [
+  buildInputs = with libsForQt5; [
     kcolorpicker
     kimageannotator
     qtsvg
     qtx11extras
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/ksnip/ksnip";
     description = "Cross-platform screenshot tool with many annotation features";
     longDescription = ''
@@ -80,9 +77,9 @@ stdenv.mkDerivation rec {
       - User-defined actions for taking screenshot and post-processing.
       - Many configuration options.
     '';
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ x3ro ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ x3ro ];
+    platforms = lib.platforms.linux;
     mainProgram = "ksnip";
   };
-}
+})
