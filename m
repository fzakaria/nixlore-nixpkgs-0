From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] z3: 5.1.0 -> 5.3.2
Date: Wed, 28 Oct 2026 08:09:08 +0000
Message-ID: <579961.patch.c293e216447c@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961/commits/c293e216447c4e1465b0893a33ca34e928ec24c5
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Z3 and replace the old pkg-config patch with path substitutions compatible with the new template.
Keep the existing builder selection for this update.

Related: https://github.com/NixOS/nixpkgs/pull/574726
https://github.com/Z3Prover/z3/releases/tag/z3-5.3.2

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/z3/z3/fix-pkg-config-paths.patch | 21 ------------------
 pkgs/by-name/z3/z3/package.nix                | 22 ++++++++++---------
 2 files changed, 12 insertions(+), 31 deletions(-)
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
index ac3f6224a977..4758490d9b96 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -29,19 +29,15 @@ assert
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "z3";
-  version = "5.1.0";
+  version = "5.3.2";
 
   src = fetchFromGitHub {
     owner = "Z3Prover";
     repo = "z3";
     rev = "z3-${finalAttrs.version}";
-    hash = "sha256-F46bADHVe6ssQrj6oXPSi3KRGBaX//pXO3+4bMFi8Ag=";
+    hash = "sha256-vKNrsm09LGu8pgkX5Yv0XlY3u/MAawoma3BIeavS8So=";
   };
 
-  patches = lib.optionals useCmakeBuild [
-    ./fix-pkg-config-paths.patch
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -62,10 +58,16 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = lib.optionals ocamlBindings [ zarith ];
   enableParallelBuilding = true;
 
-  postPatch = lib.optionalString ocamlBindings ''
-    export OCAMLFIND_DESTDIR=$ocaml/lib/ocaml/${ocaml.version}/site-lib
-    mkdir -p $OCAMLFIND_DESTDIR/stublibs
-  '';
+  postPatch =
+    lib.optionalString useCmakeBuild ''
+      substituteInPlace z3.pc.cmake.in \
+        --replace-fail "\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
+        --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
+    ''
+    + lib.optionalString ocamlBindings ''
+      export OCAMLFIND_DESTDIR=$ocaml/lib/ocaml/${ocaml.version}/site-lib
+      mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    '';
 
   configurePhase = lib.optionalString (!useCmakeBuild) ''
     runHook preConfigure
