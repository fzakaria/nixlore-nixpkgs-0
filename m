From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agda: set `AGDA_DIR` instead of `--library-file` in the wrapper
Date: Fri, 09 Oct 2026 09:35:41 +0000
Message-ID: <572074.patch.f664337713e7@nixpkgs.nixlore.dev>
In-Reply-To: <572074@nixpkgs.nixlore.dev>
References: <572074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572074/commits/f664337713e7a5706c38349eb1993bf33b19a81e
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows us to provide a default `defaults` file even for Agda, which
does not support `--defaults-file`.
---
 pkgs/build-support/agda/default.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index 8f3eb94c2dbf..7bae65728e6f 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -8,6 +8,7 @@
   runCommand,
   makeWrapper,
   writeText,
+  linkFarm,
   ghcWithPackages,
   nixosTests,
 }:
@@ -45,6 +46,19 @@ let
     in
     writeText "defaults" (concatMapStrings (p: "${p.libraryName}\n") pkgs');
 
+  mkAgdaDir =
+    pkgs:
+    linkFarm "agda-dir" [
+      {
+        name = "libraries";
+        path = mkLibraryFile pkgs;
+      }
+      {
+        name = "defaults";
+        path = mkDefaultsFile pkgs;
+      }
+    ];
+
   withPackages' =
     {
       pkgs,
@@ -54,6 +68,7 @@ let
     let
       libraryFile = mkLibraryFile pkgs;
       defaultsFile = mkDefaultsFile pkgs;
+      agdaDir = mkAgdaDir pkgs;
       pname = "${Agda.meta.mainProgram}WithPackages";
       version = Agda.version;
     in
@@ -67,6 +82,7 @@ let
             withPackages
             libraryFile
             defaultsFile
+            agdaDir
             ;
           tests = {
             inherit (nixosTests) agda;
@@ -80,8 +96,7 @@ let
         mkdir -p $out/bin
         makeWrapper ${lib.getExe Agda} $out/bin/${Agda.meta.mainProgram} \
           ${lib.optionalString (ghc != null && !isMikan) ''--add-flags "--with-compiler=${ghc}/bin/ghc"''} \
-          --add-flags "--library-file=${libraryFile}" \
-          ${lib.optionalString isMikan ''--add-flags "--defaults-file=${defaultsFile}"''} \
+          --set-default AGDA_DIR ${agdaDir} \
           --add-flags ${lib.escapeShellArg (lib.escapeShellArgs extraFlags)}
         if [ -e ${lib.getExe' Agda "agda-mode"} ]; then
           ln -s ${lib.getExe' Agda "agda-mode"} $out/bin/agda-mode
