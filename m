From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nix fmt.
Date: Thu, 04 Dec 2025 18:57:31 +0000
Message-ID: <467894.patch.d709c76028c0@nixpkgs.nixlore.dev>
In-Reply-To: <467894@nixpkgs.nixlore.dev>
References: <467894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467894/commits/d709c76028c095da6814b4f040ed4bab988c02b7
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdstk/package.nix | 36 ++++++++++++++++++-------------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/gd/gdstk/package.nix b/pkgs/by-name/gd/gdstk/package.nix
index ba024648c704..c4d4ff286e2c 100644
--- a/pkgs/by-name/gd/gdstk/package.nix
+++ b/pkgs/by-name/gd/gdstk/package.nix
@@ -1,16 +1,22 @@
-{ lib, stdenv, fetchurl, zlib, python3Packages }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  zlib,
+  python3Packages,
+}:
 
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonPackage {
   pname = "gdstk";
   version = "0.9.61";
-  
+
   format = "wheel";
 
   src = fetchurl {
     url = "https://files.pythonhosted.org/packages/74/72/cc46f132741e541995ede7fccf9820f105fb2296ab70192bd27de56190f2/gdstk-0.9.61-cp313-cp313-manylinux_2_28_x86_64.whl";
     sha256 = "+rZ8zdgCnvfrhz+MmPh13CZlpeRa9889KnoPQBgmodM=";
   };
-  
+
   # 🔑 CRITICAL FIX: Include C runtime dependencies.
   buildInputs = [
     zlib # For libz.so.1
@@ -23,17 +29,17 @@ python3Packages.buildPythonPackage rec {
 
   # 🔑 CRITICAL FIX: Custom phase to manually set LD_LIBRARY_PATH for all C/C++ dependencies.
   pythonImportsCheckPhase = ''
-    echo "Running custom pythonImportsCheckPhase with explicit LD_LIBRARY_PATH"
-    
-    # Explicitly set the path for libz.so.1 AND libstdc++.so.6
-    export LD_LIBRARY_PATH="${zlib}/lib:${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
-    
-    # Execute the import check command manually
-    ${python3Packages.python.interpreter} -c '
-import sys; 
-import importlib; 
-list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
-' gdstk
+        echo "Running custom pythonImportsCheckPhase with explicit LD_LIBRARY_PATH"
+
+        # Explicitly set the path for libz.so.1 AND libstdc++.so.6
+        export LD_LIBRARY_PATH="${zlib}/lib:${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
+
+        # Execute the import check command manually
+        ${python3Packages.python.interpreter} -c '
+    import sys;
+    import importlib;
+    list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
+    ' gdstk
   '';
 
   meta = with lib; {
