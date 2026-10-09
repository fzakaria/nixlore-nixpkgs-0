From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agda: make infrastructure aware of Mikan
Date: Fri, 09 Oct 2026 09:35:40 +0000
Message-ID: <572074.patch.7771fb3c6114@nixpkgs.nixlore.dev>
In-Reply-To: <572074@nixpkgs.nixlore.dev>
References: <572074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572074/commits/7771fb3c6114c3f77c5250c63270ad37d354ecca
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- do not add `--with-compiler` to the wrapper when using Mikan
  (compilation is not supported)
- add `--defaults-file` to the wrapper when using Mikan
- add `.mki` to the list of recognised extensions for installing built libraries
- rename the main package in the package set from `agda` to `${Agda.meta.mainProgram}` and expose `withPackages` directly
- make `agdaPackages.lib.interfaceFile` behave correctly for Mikan (note that
  this function isn't used anywhere in nixpkgs)
- add `extraFlags` to the wrapper
---
 nixos/tests/agda/override-with-backend.nix |  2 +-
 pkgs/build-support/agda/default.nix        | 23 +++++++++++++++++-----
 pkgs/build-support/agda/lib.nix            |  6 +++---
 pkgs/top-level/agda-packages.nix           | 12 ++++++++---
 4 files changed, 31 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/agda/override-with-backend.nix b/nixos/tests/agda/override-with-backend.nix
index bb64a473ee5d..5d1324329f06 100644
--- a/nixos/tests/agda/override-with-backend.nix
+++ b/nixos/tests/agda/override-with-backend.nix
@@ -39,7 +39,7 @@ in
     in
     {
       environment.systemPackages = [
-        (agdaPackages.agda.withPackages {
+        (agdaPackages.withPackages {
           pkgs = p: [ p.standard-library ];
         })
       ];
diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index a6c8982791f2..8f3eb94c2dbf 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -29,22 +29,31 @@ let
     optionalString
     ;
 
+  isMikan = Agda.meta.mainProgram == "mikan";
+
   mkLibraryFile =
     pkgs:
     let
       pkgs' = if isList pkgs then pkgs else pkgs self;
     in
-    writeText "libraries" ''
-      ${(concatMapStringsSep "\n" (p: "${p}/${p.libraryFile}") pkgs')}
-    '';
+    writeText "libraries" (concatMapStrings (p: "${p}/${p.libraryFile}\n") pkgs');
+
+  mkDefaultsFile =
+    pkgs:
+    let
+      pkgs' = if isList pkgs then pkgs else pkgs self;
+    in
+    writeText "defaults" (concatMapStrings (p: "${p.libraryName}\n") pkgs');
 
   withPackages' =
     {
       pkgs,
       ghc ? ghcWithPackages (p: with p; [ ieee754 ]),
+      extraFlags ? [ ],
     }:
     let
       libraryFile = mkLibraryFile pkgs;
+      defaultsFile = mkDefaultsFile pkgs;
       pname = "${Agda.meta.mainProgram}WithPackages";
       version = Agda.version;
     in
@@ -57,6 +66,7 @@ let
           inherit
             withPackages
             libraryFile
+            defaultsFile
             ;
           tests = {
             inherit (nixosTests) agda;
@@ -69,8 +79,10 @@ let
       ''
         mkdir -p $out/bin
         makeWrapper ${lib.getExe Agda} $out/bin/${Agda.meta.mainProgram} \
-          ${lib.optionalString (ghc != null) ''--add-flags "--with-compiler=${ghc}/bin/ghc"''} \
-          --add-flags "--library-file=${libraryFile}"
+          ${lib.optionalString (ghc != null && !isMikan) ''--add-flags "--with-compiler=${ghc}/bin/ghc"''} \
+          --add-flags "--library-file=${libraryFile}" \
+          ${lib.optionalString isMikan ''--add-flags "--defaults-file=${defaultsFile}"''} \
+          --add-flags ${lib.escapeShellArg (lib.escapeShellArgs extraFlags)}
         if [ -e ${lib.getExe' Agda "agda-mode"} ]; then
           ln -s ${lib.getExe' Agda "agda-mode"} $out/bin/agda-mode
         fi
@@ -82,6 +94,7 @@ let
     "agda"
     "agda-lib"
     "agdai"
+    "mki"
     "lagda"
     "lagda.md"
     "lagda.org"
diff --git a/pkgs/build-support/agda/lib.nix b/pkgs/build-support/agda/lib.nix
index f685b1e1bd39..714f161e545f 100644
--- a/pkgs/build-support/agda/lib.nix
+++ b/pkgs/build-support/agda/lib.nix
@@ -1,4 +1,4 @@
-{ lib }:
+{ lib, Agda }:
 {
   /*
     Returns the Agda interface file to a given Agda file.
@@ -13,9 +13,9 @@
     agdaVersion: agdaFile:
     "_build/"
     + agdaVersion
-    + "/agda/"
+    + "/${if Agda.meta.mainProgram == "mikan" then "mikan" else "agda"}/"
     + lib.head (builtins.match ''(.*\.)l?agda(\.(md|org|rst|tex|typ))?'' agdaFile)
-    + "agdai";
+    + (if Agda.meta.mainProgram == "mikan" then "mki" else "agdai");
 
   /*
     Takes an arbitrary derivation and says whether it is an agda library package
diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
index b9fab48170a6..3f1d33f0f459 100644
--- a/pkgs/top-level/agda-packages.nix
+++ b/pkgs/top-level/agda-packages.nix
@@ -23,11 +23,17 @@ let
         ;
     in
     {
-      inherit mkLibraryFile mkDerivation;
+      inherit withPackages mkLibraryFile mkDerivation;
 
-      lib = lib.extend (final: prev: import ../build-support/agda/lib.nix { lib = prev; });
+      lib = lib.extend (
+        final: prev:
+        import ../build-support/agda/lib.nix {
+          lib = prev;
+          inherit Agda;
+        }
+      );
 
-      agda = withPackages [ ];
+      ${Agda.meta.mainProgram} = withPackages [ ];
 
       standard-library = callPackage ../development/libraries/agda/standard-library { };
 
