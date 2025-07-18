From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hydrogen: refactor package definitions and meta section & finalAttrs
Date: Fri, 18 Jul 2025 13:33:01 +0000
Message-ID: <426384.patch.282e9e2af8f8@nixpkgs.nixlore.dev>
In-Reply-To: <426384@nixpkgs.nixlore.dev>
References: <426384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426384/commits/282e9e2af8f8ecb8c37ba9bf0b8475e42aeda7a3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydrogen/package.nix | 56 ++++++++++++++--------------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/hy/hydrogen/package.nix b/pkgs/by-name/hy/hydrogen/package.nix
index 6d81b7cc4a6d..89b2f022f093 100644
--- a/pkgs/by-name/hy/hydrogen/package.nix
+++ b/pkgs/by-name/hy/hydrogen/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  wrapQtAppsHook,
   alsa-lib,
   ladspa-sdk,
   lash,
@@ -14,51 +13,52 @@
   libpulseaudio,
   libsndfile,
   lrdf,
-  qtbase,
-  qttools,
-  qtxmlpatterns,
+  qt5,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hydrogen";
   version = "1.2.4";
 
   src = fetchFromGitHub {
     owner = "hydrogen-music";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-OMd8t043JVfMEfRjLdcE/R/4ymGp2yennkCjyX75r8Q=";
+    repo = "hydrogen";
+    tag = finalAttrs.version;
+    hash = "sha256-OMd8t043JVfMEfRjLdcE/R/4ymGp2yennkCjyX75r8Q=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    alsa-lib
-    ladspa-sdk
-    lash
-    libarchive
-    libjack2
-    liblo
-    libpulseaudio
-    libsndfile
-    lrdf
-    qtbase
-    qttools
-    qtxmlpatterns
+    qt5.wrapQtAppsHook
   ];
+  buildInputs =
+    [
+      alsa-lib
+      ladspa-sdk
+      lash
+      libarchive
+      libjack2
+      liblo
+      libpulseaudio
+      libsndfile
+      lrdf
+    ]
+    ++ (with qt5; [
+      qtbase
+      qttools
+      qtxmlpatterns
+    ]);
 
   cmakeFlags = [
     "-DWANT_DEBUG=OFF"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Advanced drum machine";
     homepage = "http://www.hydrogen-music.org";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ orivej ];
   };
-}
+})
