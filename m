From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] idris2: Modernize derivation
Date: Mon, 22 Sep 2025 02:20:59 +0000
Message-ID: <445120.patch.103a61606816@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120/commits/103a6160681685b93a5a530369b29bbe190f49ab
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idris2/package.nix            | 38 +++++++++++--------
 pkgs/by-name/id/idris2/tests.nix              |  3 +-
 pkgs/development/compilers/idris2/default.nix |  2 +
 3 files changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/id/idris2/package.nix b/pkgs/by-name/id/idris2/package.nix
index b34cda66e497..d2d276683f01 100644
--- a/pkgs/by-name/id/idris2/package.nix
+++ b/pkgs/by-name/id/idris2/package.nix
@@ -1,18 +1,18 @@
-# Almost 1:1 copy of idris2's nix/package.nix. Some work done in their flake.nix
-# we do here instead.
 {
-  stdenv,
   lib,
+  stdenv,
+  fetchFromGitHub,
   chez,
   chez-racket,
   clang,
   gmp,
-  fetchFromGitHub,
+  installShellFiles,
   makeWrapper,
   gambit,
   nodejs,
   zsh,
   callPackage,
+  idris2Packages,
 }:
 
 # NOTICE: An `idris2WithPackages` is available at: https://github.com/claymager/idris2-pkgs
@@ -24,22 +24,22 @@ let
     else
       chez-racket;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "idris2";
   version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "idris-lang";
     repo = "Idris2";
-    rev = "v${version}";
-    sha256 = "sha256-VwveX3fZfrxEsytpbOc5Tm6rySpLFhTt5132J6rmrmM=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-VwveX3fZfrxEsytpbOc5Tm6rySpLFhTt5132J6rmrmM=";
   };
 
   strictDeps = true;
   nativeBuildInputs = [
-    makeWrapper
     clang
     platformChez
+    installShellFiles
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ zsh ];
   buildInputs = [
@@ -47,11 +47,9 @@ stdenv.mkDerivation rec {
     gmp
   ];
 
-  prePatch = ''
-    patchShebangs --build tests
-  '';
+  enableParallelBuilding = true;
 
-  makeFlags = [ "PREFIX=$(out)" ] ++ lib.optional stdenv.hostPlatform.isDarwin "OS=";
+  makeFlags = [ "PREFIX=${placeholder "out"}" ] ++ lib.optional stdenv.hostPlatform.isDarwin "OS=";
 
   # The name of the main executable of pkgs.chez is `scheme`
   buildFlags = [
@@ -59,6 +57,7 @@ stdenv.mkDerivation rec {
     "SCHEME=scheme"
   ];
 
+  doCheck = false;
   checkTarget = "test";
   nativeCheckInputs = [
     gambit
@@ -99,21 +98,30 @@ stdenv.mkDerivation rec {
         --suffix IDRIS2_PACKAGE_PATH ':' "${globalLibrariesPath}" \
         --suffix DYLD_LIBRARY_PATH ':' "$out/${name}/lib" \
         --suffix LD_LIBRARY_PATH ':' "$out/${name}/lib"
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd idris2 \
+        --bash <($out/bin/idris2 --bash-completion-script idris2)
     '';
 
   # Run package tests
-  passthru.tests = callPackage ./tests.nix { inherit pname; };
+  passthru.tests = callPackage ./tests.nix {
+    idris2 = finalAttrs.finalPackage;
+    idris2Packages = idris2Packages.override { idris2 = finalAttrs.finalPackage; };
+  };
 
   meta = {
     description = "Purely functional programming language with first class types";
     mainProgram = "idris2";
     homepage = "https://github.com/idris-lang/Idris2";
+    changelog = "https://github.com/idris-lang/Idris2/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       fabianhjr
       wchresta
       mattpolzin
+      RossSmyth
     ];
-    inherit (chez.meta) platforms;
+    platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/id/idris2/tests.nix b/pkgs/by-name/id/idris2/tests.nix
index b26227d7c4ed..6abf9435fcc1 100644
--- a/pkgs/by-name/id/idris2/tests.nix
+++ b/pkgs/by-name/id/idris2/tests.nix
@@ -2,7 +2,6 @@
   stdenv,
   runCommand,
   lib,
-  pname,
   idris2,
   idris2Packages,
   zsh,
@@ -18,6 +17,7 @@ let
       packages ? [ ],
     }:
     let
+      inherit (idris2) pname;
       packageString = builtins.concatStringsSep " " (map (p: "--package " + p) packages);
     in
     runCommand "${pname}-${testName}"
@@ -61,6 +61,7 @@ let
       expectedTree,
     }:
     let
+      inherit (idris2) pname;
       idrisPkg = transformBuildIdrisOutput (idris2Packages.buildIdris buildIdrisArgs);
     in
     runCommand "${pname}-${testName}"
diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index 1083a9b653f8..8cb6edca8fcd 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -3,6 +3,8 @@
   inherit idris2;
   idris2Api = callPackage ./idris2-api.nix { };
   idris2Lsp = callPackage ./idris2-lsp.nix { };
+
   pack = callPackage ./pack.nix { };
+
   buildIdris = callPackage ./build-idris.nix { };
 }
