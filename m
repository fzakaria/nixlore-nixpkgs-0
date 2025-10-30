From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyglet: 2.0.10 -> 2.1.9
Date: Thu, 30 Oct 2025 06:23:15 +0000
Message-ID: <456919.patch.506f06214cd2@nixpkgs.nixlore.dev>
In-Reply-To: <456919@nixpkgs.nixlore.dev>
References: <456919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456919/commits/506f06214cd20e79eba0fb5259a08c1cce35242e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyglet/pyglet/compare/v2.0.10...v2.1.9

Changelog: https://github.com/pyglet/pyglet/blob/v2.1.9/RELEASE_NOTES
---
 .../python-modules/pyglet/default.nix         | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index ecf741205aea..8cd0c81b9280 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -2,9 +2,8 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchPypi,
-  unzip,
-  pythonOlder,
+  fetchFromGitHub,
+  flit-core,
   libGL,
   libGLU,
   xorg,
@@ -22,15 +21,15 @@
 }:
 
 buildPythonPackage rec {
-  version = "2.0.10";
-  format = "setuptools";
+  version = "2.1.9";
   pname = "pyglet";
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-JCvrGzvWfFvr3+W6EexWtpathrUMbn8qMX+NeDJWuck=";
-    extension = "zip";
+  src = fetchFromGitHub {
+    owner = "pyglet";
+    repo = "pyglet";
+    tag = "v${version}";
+    hash = "sha256-hdLqtSvtsj6dcpTxFAs2UO27gkUAlsdjsi624ucpGU8=";
   };
 
   # find_library doesn't reliably work with nix (https://github.com/NixOS/nixpkgs/issues/7307).
@@ -77,6 +76,10 @@ buildPythonPackage rec {
                   path = '${xorg.libXi}/lib/libXi${ext}'
               elif name == 'Xinerama':
                   path = '${xorg.libXinerama}/lib/libXinerama${ext}'
+              elif name == 'Xrandr':
+                  path = '${lib.getLib xorg.libXrandr}/lib/libXrandr${ext}'
+              elif name == 'Xrender':
+                  path = '${lib.getLib xorg.libXrender}/lib/libXrender${ext}'
               elif name == 'Xxf86vm':
                   path = '${xorg.libXxf86vm}/lib/libXxf86vm${ext}'
               elif name == 'harfbuzz':
@@ -115,7 +118,7 @@ buildPythonPackage rec {
       EOF
     '';
 
-  nativeBuildInputs = [ unzip ];
+  build-system = [ flit-core ];
 
   # needs GL set up which isn't really possible in a build environment even in headless mode.
   # tests do run and pass in nix-shell, however.
@@ -140,6 +143,7 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "http://www.pyglet.org/";
+    changelog = "https://github.com/pyglet/pyglet/blob/${src.tag}/RELEASE_NOTES";
     description = "Cross-platform windowing and multimedia library";
     license = lib.licenses.bsd3;
     # The patch needs adjusting for other platforms.
