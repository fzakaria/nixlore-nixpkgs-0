From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyopengl_accelerate: 3.1.9 -> 3.1.10
Date: Tue, 26 Aug 2025 14:19:35 +0000
Message-ID: <437124.patch.403c427884ce@nixpkgs.nixlore.dev>
In-Reply-To: <437124@nixpkgs.nixlore.dev>
References: <437124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437124/commits/403c427884ce2df6678efdcfdfb74a5181638e83
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopengl-accelerate/default.nix     | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyopengl-accelerate/default.nix b/pkgs/development/python-modules/pyopengl-accelerate/default.nix
index c56ab161a921..551b059d8f34 100644
--- a/pkgs/development/python-modules/pyopengl-accelerate/default.nix
+++ b/pkgs/development/python-modules/pyopengl-accelerate/default.nix
@@ -10,14 +10,15 @@
 
 buildPythonPackage rec {
   pname = "pyopengl-accelerate";
-  version = "3.1.9";
+  version = "3.1.10";
   format = "pyproject";
 
   src = fetchPypi {
     pname = "pyopengl_accelerate";
     inherit version;
-    hash = "sha256-hZV8fHaXWBj/dZ7JJD+dxwke9vNz6jei61DDIP2ahvM=";
+    hash = "sha256-gnUcg/Cm9zK4tZI5kO3CRB04F2qYdWsXGOjWxDefWnE=";
   };
+
   build-system = [
     cython
     numpy
@@ -25,11 +26,6 @@ buildPythonPackage rec {
     wheel
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=int-conversion"
-    "-Wno-error=incompatible-pointer-types"
-  ];
-
   meta = {
     description = "This set of C (Cython) extensions provides acceleration of common operations for slow points in PyOpenGL 3.x";
     homepage = "https://pyopengl.sourceforge.net/";
