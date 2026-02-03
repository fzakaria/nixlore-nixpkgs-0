From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.screeninfo: fix darwin build
Date: Tue, 03 Feb 2026 23:06:30 +0000
Message-ID: <486741.patch.5e2d5249d9e5@nixpkgs.nixlore.dev>
In-Reply-To: <486741@nixpkgs.nixlore.dev>
References: <486741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486741/commits/5e2d5249d9e5b43ddc81fd7a8598b41734acf6b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 23e144bb23b459444bf6131d2bd36aa95897ca54)
---
 .../python-modules/screeninfo/default.nix            | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/screeninfo/default.nix b/pkgs/development/python-modules/screeninfo/default.nix
index 508d4d3e0f1a..a049c289cd74 100644
--- a/pkgs/development/python-modules/screeninfo/default.nix
+++ b/pkgs/development/python-modules/screeninfo/default.nix
@@ -7,6 +7,8 @@
   libXinerama,
   libXrandr,
   poetry-core,
+  pyobjc-framework-Cocoa,
+  cython,
   pytestCheckHook,
   pythonOlder,
 }:
@@ -25,9 +27,14 @@ buildPythonPackage rec {
     hash = "sha256-TEy4wff0eRRkX98yK9054d33Tm6G6qWrd9Iv+ITcFmA=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  postPatch = ''
+  dependencies = lib.optionals (stdenv.isDarwin) [
+    pyobjc-framework-Cocoa
+    cython
+  ];
+
+  postPatch = lib.optionalString (stdenv.isLinux) ''
     substituteInPlace screeninfo/enumerators/xinerama.py \
       --replace 'load_library("X11")' 'ctypes.cdll.LoadLibrary("${libX11}/lib/libX11.so")' \
       --replace 'load_library("Xinerama")' 'ctypes.cdll.LoadLibrary("${libXinerama}/lib/libXinerama.so")'
@@ -46,7 +53,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "screeninfo" ];
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Fetch location and size of physical screens";
     homepage = "https://github.com/rr-/screeninfo";
     license = lib.licenses.mit;
