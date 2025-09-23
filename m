From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osgqt: fix for CMake v4
Date: Tue, 23 Sep 2025 17:19:53 +0000
Message-ID: <445587.patch.af3064e719dc@nixpkgs.nixlore.dev>
In-Reply-To: <445587@nixpkgs.nixlore.dev>
References: <445587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445587/commits/af3064e719dcbefc9e3651750033557fcc24dce3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. https://github.com/openscenegraph/osgQt/pull/65, but upstream does
not seem reactive.

part of https://github.com/NixOS/nixpkgs/issues/445447
---
 pkgs/by-name/os/osgqt/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/os/osgqt/package.nix b/pkgs/by-name/os/osgqt/package.nix
index 12e88648edd8..7951271934b9 100644
--- a/pkgs/by-name/os/osgqt/package.nix
+++ b/pkgs/by-name/os/osgqt/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osgQt";
-  version = "3.5.7";
+  version = "3.5.7-unstable-2025-10-08";
 
   src = fetchFromGitHub {
     owner = "openscenegraph";
     repo = "osgQt";
-    rev = finalAttrs.version;
-    hash = "sha256-iUeIqRDlcAHdKXWAi4WhEaOCxa7ZivQw0K5E7ccEKnM=";
+    rev = "effd111b747d786d4937de93973188a48eee3412";
+    hash = "sha256-+rjy2a266p755Mbfk6jRApiERpOL8axHklK0cYokX40=";
   };
 
   buildInputs = [ libsForQt5.qtbase ];
@@ -32,13 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DOpenGL_GL_PREFERENCE=GLVND"
   ];
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      "FIND_PACKAGE(Qt5Widgets REQUIRED)" \
-      "FIND_PACKAGE(Qt5Widgets REQUIRED)
-       FIND_PACKAGE(Qt5OpenGL REQUIRED)"
-  '';
-
   meta = {
     description = "Qt bindings for OpenSceneGraph";
     homepage = "https://github.com/openscenegraph/osgQt";
