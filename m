From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.gmsh: use python3Packages
Date: Thu, 17 Jul 2025 09:22:37 +0000
Message-ID: <426043.patch.485fd2c0fa48@nixpkgs.nixlore.dev>
In-Reply-To: <426043@nixpkgs.nixlore.dev>
References: <426043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426043/commits/485fd2c0fa4842974b9fff1d6c5a68fec9b80e3b
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmsh/package.nix   | 29 ++++++++++++++++-------------
 pkgs/top-level/python-packages.nix |  2 +-
 2 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index 271950d1a087..2f5793d4b950 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -16,12 +16,11 @@
   xorg,
   opencascade-occt,
   llvmPackages,
-  python ? null,
+  python3Packages,
   enablePython ? false,
 }:
 
 assert (!blas.isILP64) && (!lapack.isILP64);
-assert enablePython -> (python != null);
 
 stdenv.mkDerivation rec {
   pname = "gmsh";
@@ -32,6 +31,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-d5chRfQxcmAm1QWWpqRPs8HJXCElUhjWaVWAa4btvo0=";
   };
 
+  nativeBuildInputs = [
+    cmake
+    gfortran
+  ]
+  ++ lib.optional (
+    enablePython && stdenv.buildPlatform == stdenv.hostPlatform
+  ) python3Packages.pythonImportsCheckHook;
+
   buildInputs = [
     blas
     lapack
@@ -54,8 +61,7 @@ stdenv.mkDerivation rec {
     xorg.libSM
     xorg.libICE
   ]
-  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp
-  ++ lib.optional enablePython python;
+  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
   patches = [
     (fetchpatch {
@@ -76,18 +82,15 @@ stdenv.mkDerivation rec {
     "-DENABLE_OPENMP=ON"
   ];
 
-  nativeBuildInputs = [
-    cmake
-    gfortran
-  ];
+  doCheck = true;
 
-  postFixup = lib.optionalString enablePython ''
-    mkdir -p $out/lib/python${python.pythonVersion}/site-packages
-    mv $out/lib/gmsh.py $out/lib/python${python.pythonVersion}/site-packages
-    mv $out/lib/*.dist-info $out/lib/python${python.pythonVersion}/site-packages
+  postInstall = lib.optionalString enablePython ''
+    mkdir -p $out/${python3Packages.python.sitePackages}
+    mv $out/lib/gmsh.py $out/${python3Packages.python.sitePackages}
+    mv $out/lib/*.dist-info $out/${python3Packages.python.sitePackages}
   '';
 
-  doCheck = true;
+  pythonImportsCheck = [ "gmsh" ];
 
   meta = {
     description = "Three-dimensional finite element mesh generator";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c6e5180a9ce..4703e4493143 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5885,7 +5885,7 @@ self: super: with self; {
 
   gmsh = toPythonModule (
     pkgs.gmsh.override {
-      inherit (self) python;
+      python3Packages = self;
       enablePython = true;
     }
   );
