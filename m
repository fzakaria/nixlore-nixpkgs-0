From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] csound-qt: 1.1.3 -> 7.0.0-beta1
Date: Mon, 12 Jan 2026 14:28:15 +0000
Message-ID: <479367.patch.a5d2f4f5121e@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/a5d2f4f5121ecb804fc282c2736f8024d0b8e579
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csound-qt/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cs/csound-qt/package.nix b/pkgs/by-name/cs/csound-qt/package.nix
index 1ef8907eaf19..e3fbdb5f0492 100644
--- a/pkgs/by-name/cs/csound-qt/package.nix
+++ b/pkgs/by-name/cs/csound-qt/package.nix
@@ -5,34 +5,35 @@
   desktop-file-utils,
   fetchFromGitHub,
   python3,
-  python-qt,
   rtmidi,
-  libsForQt5,
+  qt6,
+  alsa-lib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "csound-qt";
-  version = "1.1.3";
+  version = "7.0.0-beta1";
 
   src = fetchFromGitHub {
     owner = "CsoundQt";
     repo = "CsoundQt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZdQwWRAr6AKLmZ/L0lSxIlvWRLoZIKinn7BAQiR+luk=";
+    hash = "sha256-R/rGbLVJBjMimne3yDoPJKwrXyRqhfepV3g0Uaj/dbY=";
   };
 
   patches = [
     ./rtmidipath.patch
   ];
 
-  nativeBuildInputs = with libsForQt5; [
+  nativeBuildInputs = with qt6; [
     qmake
     qtwebengine
-    qtxmlpatterns
+    qtdeclarative
     wrapQtAppsHook
   ];
 
   buildInputs = [
+    alsa-lib
     csound
     desktop-file-utils
     rtmidi
@@ -41,15 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
   qmakeFlags = [
     "qcs.pro"
     "CONFIG+=rtmidi"
-    "CONFIG+=pythonqt"
     "CONFIG+=record_support"
     "CONFIG+=html_webengine"
     "CSOUND_INCLUDE_DIR=${csound}/include/csound"
     "CSOUND_LIBRARY_DIR=${csound}/lib"
     "RTMIDI_DIR=${rtmidi.src}"
-    "PYTHONQT_SRC_DIR=${python-qt.src}"
-    "PYTHONQT_LIB_DIR=${python-qt}/lib"
-    "LIBS+=-L${python-qt}/lib"
     "INSTALL_DIR=${placeholder "out"}"
     "SHARE_DIR=${placeholder "out"}/share"
     "PYTHON_DIR=${python3}"
