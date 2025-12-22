From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyeffects: 8.0.6 -> 8.0.8
Date: Mon, 22 Dec 2025 20:06:09 +0000
Message-ID: <473404.patch.7265ec291f24@nixpkgs.nixlore.dev>
In-Reply-To: <473404@nixpkgs.nixlore.dev>
References: <473404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473404/commits/7265ec291f24333fb992669c586a60964dc40df5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6b0fa5397c7a04a4e65c742b11901b28a6f130d6)
---
 pkgs/by-name/ea/easyeffects/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
index ebd59cc7ca31..e0962dbb811d 100644
--- a/pkgs/by-name/ea/easyeffects/package.nix
+++ b/pkgs/by-name/ea/easyeffects/package.nix
@@ -14,8 +14,7 @@
   ladspaH,
   libbs2b,
   libebur128,
-  libportal-qt6,
-  libsamplerate,
+  libmysofa,
   libsigcxx30,
   libsndfile,
   lilv,
@@ -43,11 +42,9 @@ let
   inherit (qt6)
     qtbase
     qtgraphs
-    qtwebengine
     wrapQtAppsHook
     ;
   inherit (kdePackages)
-    appstream-qt
     breeze
     breeze-icons
     extra-cmake-modules
@@ -62,13 +59,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "easyeffects";
-  version = "8.0.6";
+  version = "8.0.8";
 
   src = fetchFromGitHub {
     owner = "wwmm";
     repo = "easyeffects";
     tag = "v${version}";
-    hash = "sha256-5UPwCdpFU1SiD9nlQd99lAK7QdC9jcizj5X3BhBYJ4U=";
+    hash = "sha256-Pw9rMYHrRBSttdtElWDH1YOF0tNWgb2zBzJBI9jJe4Q=";
   };
 
   patches = [ ./qmlmodule-fix.patch ];
@@ -86,7 +83,6 @@ stdenv.mkDerivation rec {
   dontWrapGApps = true;
 
   buildInputs = [
-    appstream-qt
     breeze
     breeze-icons
     deepfilternet
@@ -103,8 +99,7 @@ stdenv.mkDerivation rec {
     qqc2-desktop-style
     libbs2b
     libebur128
-    libportal-qt6
-    libsamplerate
+    libmysofa
     libsigcxx30
     libsndfile
     lilv
@@ -113,7 +108,6 @@ stdenv.mkDerivation rec {
     pipewire
     qtbase
     qtgraphs
-    qtwebengine
     rnnoise
     rubberband
     soundtouch
@@ -154,7 +148,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Audio effects for PipeWire applications";
     homepage = "https://github.com/wwmm/easyeffects";
-    changelog = "https://github.com/wwmm/easyeffects/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/wwmm/easyeffects/blob/v${version}/src/contents/docs/community/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       getchoo
