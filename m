From: "Ian Mitchell" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] supercollider: update from 3.13.1 to 3.14.1
Date: Mon, 01 Jun 2026 16:09:43 +0000
Message-ID: <526765.patch.d353a0a5ffd2@nixpkgs.nixlore.dev>
In-Reply-To: <526765@nixpkgs.nixlore.dev>
References: <526765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526765/commits/d353a0a5ffd2a932105bb138de625360b6393c44
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/supercollider/default.nix    | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index b1534f8c25aa..9af09c3b6386 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -12,13 +12,9 @@
   fftw,
   curl,
   gcc,
-  libsForQt5,
   libxt,
-  qtbase,
-  qttools,
+  qt6,
   readline,
-  qtwebsockets,
-  qtwayland,
   useSCEL ? false,
   emacs,
   gitUpdater,
@@ -30,11 +26,11 @@
 
 stdenv.mkDerivation rec {
   pname = "supercollider";
-  version = "3.13.1";
+  version = "3.14.1";
 
   src = fetchurl {
     url = "https://github.com/supercollider/supercollider/releases/download/Version-${version}/SuperCollider-${version}-Source.tar.bz2";
-    sha256 = "sha256-aXnAFdqs/bVZMovoDV1P4mv2PtdFD2QuXHjnsnEyMSs=";
+    sha256 = "sha256:ee640c68777ae697682066ce5c4a8b7e56c5b223e76c79c13b5be5387ee55bb2";
   };
 
   patches = [
@@ -63,8 +59,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
-    qttools
-    libsForQt5.wrapQtAppsHook
+    qt6.qttools
+    qt6.wrapQtAppsHook
   ]
   ++ lib.optionals useSCEL [ emacs ];
 
@@ -75,9 +71,9 @@ stdenv.mkDerivation rec {
     fftw
     curl
     libxt
-    qtbase
-    qtwebsockets
-    qtwayland
+    qt6.qtbase
+    qt6.qtwebsockets
+    qt6.qtwayland
     readline
   ]
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) alsa-lib;
