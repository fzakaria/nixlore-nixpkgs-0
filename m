From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] kicad: fix use of `optional`, remove obsolete parenthesys
Date: Wed, 03 Sep 2025 13:38:30 +0000
Message-ID: <439857.patch.c9b01a45b36e@nixpkgs.nixlore.dev>
In-Reply-To: <439857@nixpkgs.nixlore.dev>
References: <439857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439857/commits/c9b01a45b36ef35f61b74672083577fe11f85024
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/kicad/base.nix        | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index dd416109f6a5..2b98f1840bab 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -68,11 +68,11 @@ assert testing -> !stable -> throw "testing implies stable and cannot be used wi
 
 let
   opencascade-occt = opencascade-occt_7_6;
-  inherit (lib) optional optionals;
+  inherit (lib) optionals optionalString;
 in
 stdenv.mkDerivation rec {
   pname = "kicad-base";
-  version = if (stable) then kicadVersion else builtins.substring 0 10 src.rev;
+  version = if stable then kicadVersion else builtins.substring 0 10 src.rev;
 
   src = kicadSrc;
 
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
       --replace "0000000000000000000000000000000000000000" "${src.rev}"
   '';
 
-  preConfigure = optional (debug) ''
+  preConfigure = optionalString debug ''
     export CFLAGS="''${CFLAGS:-} -Og -ggdb"
     export CXXFLAGS="''${CXXFLAGS:-} -Og -ggdb"
   '';
@@ -106,27 +106,27 @@ stdenv.mkDerivation rec {
     "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;qa_spice'"
     "-DKICAD_USE_CMAKE_FINDPROTOBUF=OFF"
   ]
-  ++ optional (
-    stdenv.hostPlatform.system == "aarch64-linux"
-  ) "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;'qa_spice|qa_cli'"
-  ++ optional (stable && !withNgspice) "-DKICAD_SPICE=OFF"
+  ++ optionals (stdenv.hostPlatform.system == "aarch64-linux") [
+    "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;'qa_spice|qa_cli'"
+  ]
+  ++ optionals (stable && !withNgspice) [ "-DKICAD_SPICE=OFF" ]
   ++ optionals (!withScripting) [
     "-DKICAD_SCRIPTING_WXPYTHON=OFF"
   ]
-  ++ optionals (withI18n) [
+  ++ optionals withI18n [
     "-DKICAD_BUILD_I18N=ON"
   ]
   ++ optionals (!doInstallCheck) [
     "-DKICAD_BUILD_QA_TESTS=OFF"
   ]
-  ++ optionals (debug) [
+  ++ optionals debug [
     "-DKICAD_STDLIB_DEBUG=ON"
     "-DKICAD_USE_VALGRIND=ON"
   ]
-  ++ optionals (sanitizeAddress) [
+  ++ optionals sanitizeAddress [
     "-DKICAD_SANITIZE_ADDRESS=ON"
   ]
-  ++ optionals (sanitizeThreads) [
+  ++ optionals sanitizeThreads [
     "-DKICAD_SANITIZE_THREADS=ON"
   ];
 
@@ -185,9 +185,9 @@ stdenv.mkDerivation rec {
     # This would otherwise cause a linking requirement for mbedtls.
     (nng.override { mbedtlsSupport = false; })
   ]
-  ++ optional (withScripting) wxPython
-  ++ optional (withNgspice) libngspice
-  ++ optional (debug) valgrind;
+  ++ optionals withScripting [ wxPython ]
+  ++ optionals withNgspice [ libngspice ]
+  ++ optionals debug [ valgrind ];
 
   # some ngspice tests attempt to write to $HOME/.cache/
   # this could be and was resolved with XDG_CACHE_HOME = "$TMP";
@@ -196,7 +196,7 @@ stdenv.mkDerivation rec {
   HOME = "$TMP";
 
   # debug builds fail all but the python test
-  doInstallCheck = !(debug);
+  doInstallCheck = !debug;
   installCheckTarget = "test";
 
   nativeInstallCheckInputs = [
