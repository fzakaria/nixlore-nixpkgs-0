From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: wrapGApps
Date: Fri, 19 Dec 2025 23:04:10 +0000
Message-ID: <472540.patch.3dcfa0d31a6d@nixpkgs.nixlore.dev>
In-Reply-To: <472540@nixpkgs.nixlore.dev>
References: <472540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472540/commits/3dcfa0d31a6df055d58ed10d9a5358fe0e2d1017
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index c98d0a4cd32d..4b0bb164ed96 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -4,6 +4,7 @@
   cmake,
   coin3d,
   doxygen,
+  wrapGAppsHook3,
   eigen,
   fetchFromGitHub,
   fetchpatch,
@@ -71,6 +72,7 @@ freecad-utils.makeCustomizable (
       pkg-config
       swig
       doxygen
+      wrapGAppsHook3
       qt6.wrapQtAppsHook
     ];
 
@@ -131,6 +133,8 @@ freecad-utils.makeCustomizable (
       "-DBUILD_QT6=ON"
     ];
 
+    dontWrapGApps = true;
+
     qtWrapperArgs =
       let
         binPath = lib.makeBinPath [
@@ -142,6 +146,7 @@ freecad-utils.makeCustomizable (
         "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
         "--prefix PATH : ${binPath}"
         "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
+        "\${gappsWrapperArgs[@]}"
       ];
 
     postFixup = ''
