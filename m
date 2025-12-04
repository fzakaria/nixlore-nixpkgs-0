From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix.
Date: Thu, 04 Dec 2025 18:57:30 +0000
Message-ID: <467894.patch.c1d58f348446@nixpkgs.nixlore.dev>
In-Reply-To: <467894@nixpkgs.nixlore.dev>
References: <467894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467894/commits/c1d58f348446e545127e195de34cf3bb4afa71af
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdstk/package.nix | 67 ++++++++++++++-----------------
 1 file changed, 30 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/gd/gdstk/package.nix b/pkgs/by-name/gd/gdstk/package.nix
index 87e25628db7d..ba024648c704 100644
--- a/pkgs/by-name/gd/gdstk/package.nix
+++ b/pkgs/by-name/gd/gdstk/package.nix
@@ -1,52 +1,45 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  zlib,
-  qhull,
-  python3Packages,
-  ...
-}:
+{ lib, stdenv, fetchurl, zlib, python3Packages }:
 
-# Since gdstk is primarily a Python package, we use the specific build function.
-with python3Packages;
-
-buildPythonPackage rec {
+python3Packages.buildPythonPackage rec {
   pname = "gdstk";
-  version = "0.9.61"; # Make sure this is the version you intend to package
-
-  format = "other";
+  version = "0.9.61";
+  
+  format = "wheel";
 
-  src = fetchFromGitHub {
-    owner = "heitzmann";
-    repo = "gdstk";
-    rev = "v${version}";
-    # !! IMPORTANT !!
-    # REPLACE THIS HASH. Nix will tell you the correct one if the build fails,
-    # or you can prefetch it.
-    hash = "sha256-soU+6EbyOkHGvVq230twiRzywOskhkkXFr5akBpvgBw=";
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/74/72/cc46f132741e541995ede7fccf9820f105fb2296ab70192bd27de56190f2/gdstk-0.9.61-cp313-cp313-manylinux_2_28_x86_64.whl";
+    sha256 = "+rZ8zdgCnvfrhz+MmPh13CZlpeRa9889KnoPQBgmodM=";
   };
-
-  # Dependencies for the C++ library (which the Python module links against)
+  
+  # 🔑 CRITICAL FIX: Include C runtime dependencies.
   buildInputs = [
-    zlib
-    qhull
+    zlib # For libz.so.1
+    stdenv.cc.cc.lib # <--- ADDED: For libstdc++.so.6
   ];
 
-  # Build tools needed for the C++ parts (CMake)
-  nativeBuildInputs = [ cmake ];
+  propagatedBuildInputs = [
+    python3Packages.numpy
+  ];
 
-  # Dependencies required by the Python module at runtime
-  propagatedBuildInputs = [ numpy ];
+  # 🔑 CRITICAL FIX: Custom phase to manually set LD_LIBRARY_PATH for all C/C++ dependencies.
+  pythonImportsCheckPhase = ''
+    echo "Running custom pythonImportsCheckPhase with explicit LD_LIBRARY_PATH"
+    
+    # Explicitly set the path for libz.so.1 AND libstdc++.so.6
+    export LD_LIBRARY_PATH="${zlib}/lib:${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
+    
+    # Execute the import check command manually
+    ${python3Packages.python.interpreter} -c '
+import sys; 
+import importlib; 
+list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
+' gdstk
+  '';
 
-  # The meta attributes are crucial for Nixpkgs acceptance
   meta = with lib; {
-    # Short, capitalized sentence, no trailing period.
     description = "C++ library and Python module for creation and manipulation of GDSII and OASIS files";
     homepage = "https://github.com/heitzmann/gdstk";
-    license = licenses.bsl11; # Boost Software License 1.0 (BSL-1.0)
-    # Add your maintainer handle (e.g., maintainers.gonsolo)
+    license = licenses.bsl11;
     maintainers = [ maintainers.gonsolo ];
   };
 }
