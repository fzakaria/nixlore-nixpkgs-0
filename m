From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] z3: use CMake for all bindings
Date: Wed, 28 Oct 2026 08:09:11 +0000
Message-ID: <579961.patch.e3709f7a457e@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961/commits/e3709f7a457e46760e1a028bd6860fb90dbd87c0
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use CMake and Ninja for every binding, including upstream OCaml installation, and remove the Make build path.
Repair OCaml ELF search paths and the absolute stub installation path in the Darwin hook.
F* already uses CMake for its pinned solver versions.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/z3/z3/package.nix | 88 +++++++++++++---------------------
 1 file changed, 33 insertions(+), 55 deletions(-)

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index 4758490d9b96..71ad23384aab 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   python3Packages,
   fixDarwinDylibNames,
   nix-update-script,
@@ -17,8 +16,8 @@
   zarith ? null,
   cmake,
   ninja,
+  patchelf,
   testers,
-  useCmakeBuild ? (!ocamlBindings), # TODO: remove gnu make build once cmake supports ocaml
 }:
 
 assert pythonBindings -> !stdenv.hostPlatform.isStatic;
@@ -42,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     python3Packages.python
+    cmake
+    ninja
   ]
   ++ lib.optionals pythonBindings [ python3Packages.setuptools ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ]
@@ -50,38 +51,26 @@ stdenv.mkDerivation (finalAttrs: {
     ocaml
     findlib
   ]
-  ++ lib.optionals useCmakeBuild [
-    cmake
-    ninja
+  ++ lib.optionals (ocamlBindings && stdenv.hostPlatform.isElf) [
+    patchelf
   ];
 
   propagatedBuildInputs = lib.optionals ocamlBindings [ zarith ];
   enableParallelBuilding = true;
 
-  postPatch =
-    lib.optionalString useCmakeBuild ''
-      substituteInPlace z3.pc.cmake.in \
-        --replace-fail "\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
-        --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
-    ''
-    + lib.optionalString ocamlBindings ''
-      export OCAMLFIND_DESTDIR=$ocaml/lib/ocaml/${ocaml.version}/site-lib
-      mkdir -p $OCAMLFIND_DESTDIR/stublibs
-    '';
-
-  configurePhase = lib.optionalString (!useCmakeBuild) ''
-    runHook preConfigure
-
-    ${python3Packages.python.pythonOnBuildForHost.interpreter} \
-      scripts/mk_make.py \
-      --prefix=$out \
-      ${lib.optionalString javaBindings "--java"} \
-      ${lib.optionalString ocamlBindings "--ml"} \
-      ${lib.optionalString pythonBindings "--python --pypkgdir=$out/${python3Packages.python.sitePackages}"}
-
-    cd build
-
-    runHook postConfigure
+  postPatch = ''
+    substituteInPlace z3.pc.cmake.in \
+      --replace-fail "\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
+      --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
+  ''
+  + lib.optionalString ocamlBindings ''
+    export OCAMLFIND_DESTDIR=$ocaml/lib/ocaml/${ocaml.version}/site-lib
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+  ''
+  + lib.optionalString (ocamlBindings && stdenv.hostPlatform.isDarwin) ''
+    # Upstream assumes the OCaml stub directory is relative.
+    substituteInPlace src/api/ml/CMakeLists.txt \
+      --replace-fail "\\\''${CMAKE_INSTALL_PREFIX}/" ""
   '';
 
   cmakeFlags = [
@@ -89,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "Z3_INSTALL_PYTHON_BINDINGS" pythonBindings)
     (lib.cmakeBool "Z3_BUILD_JAVA_BINDINGS" javaBindings)
     (lib.cmakeBool "Z3_INSTALL_JAVA_BINDINGS" javaBindings)
-    (lib.cmakeBool "Z3_BUILD_OCAML_BINDINGS" ocamlBindings) # FIXME: ocaml does not properly install build output on cmake
+    (lib.cmakeBool "Z3_BUILD_OCAML_BINDINGS" ocamlBindings)
     (lib.cmakeBool "Z3_SINGLE_THREADED" (!finalAttrs.enableParallelBuilding))
     (lib.cmakeBool "Z3_BUILD_LIBZ3_SHARED" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" (placeholder "out"))
@@ -103,38 +92,30 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals javaBindings [
     (lib.cmakeFeature "Z3_JAVA_JNI_LIB_INSTALLDIR" "${placeholder "java"}/lib")
     (lib.cmakeFeature "Z3_JAVA_JAR_INSTALLDIR" "${placeholder "java"}/share/java")
+  ]
+  ++ lib.optionals ocamlBindings [
+    (lib.cmakeFeature "Z3_OCAML_PACKAGE_INSTALLDIR" "${placeholder "ocaml"}/lib/ocaml/${ocaml.version}/site-lib/Z3")
+    (lib.cmakeFeature "Z3_OCAML_STUB_INSTALLDIR" "${placeholder "ocaml"}/lib/ocaml/${ocaml.version}/site-lib/stublibs")
   ];
 
   doCheck = true;
   checkPhase = ''
     runHook preCheck
 
-    ${if useCmakeBuild then "ninja test-z3" else "make test"} -j $NIX_BUILD_CORES
+    ninja test-z3 -j $NIX_BUILD_CORES
     ./test-z3 -a
 
     runHook postCheck
   '';
 
   postInstall =
-    lib.optionalString (!useCmakeBuild) (
-      ''
-        mkdir -p $dev $lib
-        mv $out/lib $lib/lib
-        mv $out/include $dev/include
-      ''
-      + lib.optionalString pythonBindings ''
-        mkdir -p $python/lib
-        mv $lib/lib/python* $python/lib/
-
-        # need to delete the lib folder to properly link the actual lib output
-        rm -rf $python/${python3Packages.python.sitePackages}/z3/lib
-      ''
-      + lib.optionalString javaBindings ''
-        mkdir -p $java/share/java $java/lib
-        mv $lib/lib/com.microsoft.z3.jar $java/share/java
-        mv $lib/lib/libz3java* $java/lib
-      ''
-    )
+    lib.optionalString (ocamlBindings && stdenv.hostPlatform.isElf) ''
+      # CMake leaves the temporary build directory in these libraries' RPATHs.
+      for file in "$OCAMLFIND_DESTDIR"/{Z3/z3ml.cmxs,stublibs/dllz3ml.so}; do
+        patchelf --add-rpath "$lib/lib" "$file"
+        patchelf --shrink-rpath --allowed-rpath-prefixes "${builtins.storeDir}" "$file"
+      done
+    ''
     + lib.optionalString pythonBindings ''
       # delete dangling symlink
       rm -f $python/${python3Packages.python.sitePackages}/z3/libz3.so.*
@@ -168,9 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
         "^z3-([0-9]+\\.[0-9]+\\.[0-9]+)$"
       ];
     };
-    tests = lib.optionalAttrs useCmakeBuild {
-      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   meta = {
@@ -184,7 +163,6 @@ stdenv.mkDerivation (finalAttrs: {
       thoughtpolice
       numinit
     ];
-    pkgConfigModules = lib.optionals useCmakeBuild [ "z3" ];
-    broken = useCmakeBuild && ocamlBindings;
+    pkgConfigModules = [ "z3" ];
   };
 })
