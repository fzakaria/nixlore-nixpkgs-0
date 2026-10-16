From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z3: 5.1.0 -> 5.3.1
Date: Fri, 16 Oct 2026 06:38:19 +0000
Message-ID: <574726.patch.4f91187454c4@nixpkgs.nixlore.dev>
In-Reply-To: <574726@nixpkgs.nixlore.dev>
References: <574726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574726/commits/4f91187454c43794a325ec38172857e964e64d7b
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Z3Prover/z3/issues/7684 is fixed, so we can default
to installing OCaml bindings using CMake instead.
---
 pkgs/by-name/z3/z3/fix-pkg-config-paths.patch | 21 ----------
 pkgs/by-name/z3/z3/package.nix                | 42 ++++++++++++-------
 2 files changed, 28 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/z3/z3/fix-pkg-config-paths.patch

diff --git a/pkgs/by-name/z3/z3/fix-pkg-config-paths.patch b/pkgs/by-name/z3/z3/fix-pkg-config-paths.patch
deleted file mode 100644
index 13b4d6f4a0a5..000000000000
--- a/pkgs/by-name/z3/z3/fix-pkg-config-paths.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/z3.pc.cmake.in b/z3.pc.cmake.in
-index 436dd6208..dd1e179c7 100644
---- a/z3.pc.cmake.in
-+++ b/z3.pc.cmake.in
-@@ -1,13 +1,10 @@
--prefix=@CMAKE_INSTALL_PREFIX@
--exec_prefix=@CMAKE_INSTALL_PREFIX@
--libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
--sharedlibdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
--includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
-+libdir=@CMAKE_INSTALL_FULL_LIBDIR@
-+includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
- 
- Name: z3
- Description: The Z3 Theorem Prover
- Version: @Z3_VERSION@
- 
- Requires:
--Libs: -L${libdir} -L${sharedlibdir} -lz3
-+Libs: -L${libdir} -lz3
- Cflags: -I${includedir}
diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index ac3f6224a977..e5e67be83326 100644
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
@@ -18,7 +17,7 @@
   cmake,
   ninja,
   testers,
-  useCmakeBuild ? (!ocamlBindings), # TODO: remove gnu make build once cmake supports ocaml
+  useCmakeBuild ? true, # fstar needs the legacy build system for older z3 versions
 }:
 
 assert pythonBindings -> !stdenv.hostPlatform.isStatic;
@@ -29,19 +28,15 @@ assert
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "z3";
-  version = "5.1.0";
+  version = "5.3.1";
 
   src = fetchFromGitHub {
     owner = "Z3Prover";
     repo = "z3";
     rev = "z3-${finalAttrs.version}";
-    hash = "sha256-F46bADHVe6ssQrj6oXPSi3KRGBaX//pXO3+4bMFi8Ag=";
+    hash = "sha256-WjVLuYMWHrwFQMTwLxt8r+QaSSPi33LTuxL/sCKKzPU=";
   };
 
-  patches = lib.optionals useCmakeBuild [
-    ./fix-pkg-config-paths.patch
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -62,10 +57,18 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = lib.optionals ocamlBindings [ zarith ];
   enableParallelBuilding = true;
 
-  postPatch = lib.optionalString ocamlBindings ''
-    export OCAMLFIND_DESTDIR=$ocaml/lib/ocaml/${ocaml.version}/site-lib
-    mkdir -p $OCAMLFIND_DESTDIR/stublibs
-  '';
+  postPatch =
+    lib.optionalString ocamlBindings ''
+      export OCAMLFIND_DESTDIR=$ocaml/lib/ocaml/${ocaml.version}/site-lib
+      mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    ''
+    + lib.optionalString useCmakeBuild ''
+      # Fix the pkg-config paths.
+      substituteInPlace z3.pc.cmake.in \
+        --replace-fail "prefix=\''${pcfiledir}/" "prefix=" \
+        --replace-fail "libdir=\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" "libdir=@CMAKE_INSTALL_FULL_LIBDIR@" \
+        --replace-fail "includedir=\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@"
+    '';
 
   configurePhase = lib.optionalString (!useCmakeBuild) ''
     runHook preConfigure
@@ -87,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "Z3_INSTALL_PYTHON_BINDINGS" pythonBindings)
     (lib.cmakeBool "Z3_BUILD_JAVA_BINDINGS" javaBindings)
     (lib.cmakeBool "Z3_INSTALL_JAVA_BINDINGS" javaBindings)
-    (lib.cmakeBool "Z3_BUILD_OCAML_BINDINGS" ocamlBindings) # FIXME: ocaml does not properly install build output on cmake
+    (lib.cmakeBool "Z3_BUILD_OCAML_BINDINGS" ocamlBindings)
     (lib.cmakeBool "Z3_SINGLE_THREADED" (!finalAttrs.enableParallelBuilding))
     (lib.cmakeBool "Z3_BUILD_LIBZ3_SHARED" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" (placeholder "out"))
@@ -101,6 +104,10 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals javaBindings [
     (lib.cmakeFeature "Z3_JAVA_JNI_LIB_INSTALLDIR" "${placeholder "java"}/lib")
     (lib.cmakeFeature "Z3_JAVA_JAR_INSTALLDIR" "${placeholder "java"}/share/java")
+  ]
+  ++ lib.optionals ocamlBindings [
+    (lib.cmakeFeature "Z3_OCAML_PACKAGE_INSTALLDIR" "${placeholder "ocaml"}/lib/ocaml/${ocaml.version}/site-lib/Z3")
+    (lib.cmakeFeature "Z3_OCAML_STUB_INSTALLDIR" "${placeholder "ocaml"}/lib/ocaml/${ocaml.version}/site-lib/stublibs")
   ];
 
   doCheck = true;
@@ -139,6 +146,14 @@ stdenv.mkDerivation (finalAttrs: {
       ln -sf $lib/lib $python/${python3Packages.python.sitePackages}/z3/lib
     '';
 
+  # remove /build from RPATH
+  preFixup = lib.optionalString (useCmakeBuild && ocamlBindings && stdenv.hostPlatform.isElf) ''
+    for f in $OCAMLFIND_DESTDIR/stublibs/dllz3ml.so $OCAMLFIND_DESTDIR/Z3/z3ml.cmxs; do
+      rpath="$(patchelf --print-rpath "$f" | tr ':' '\n' | { grep -v "^$NIX_BUILD_TOP/" || true; } | paste -sd:)"
+      patchelf --set-rpath "$lib/lib''${rpath:+:$rpath}" "$f"
+    done
+  '';
+
   doInstallCheck = true;
 
   nativeInstallCheckInputs = [
@@ -183,6 +198,5 @@ stdenv.mkDerivation (finalAttrs: {
       numinit
     ];
     pkgConfigModules = lib.optionals useCmakeBuild [ "z3" ];
-    broken = useCmakeBuild && ocamlBindings;
   };
 })
