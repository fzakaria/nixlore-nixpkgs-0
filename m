From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] haskellPackages: support structured attrs in checkFlags, buildFlags and haddockFlags
Date: Tue, 24 Nov 2026 13:25:03 +0000
Message-ID: <592570.patch.4d4b19fbb39e@nixpkgs.nixlore.dev>
In-Reply-To: <592570@nixpkgs.nixlore.dev>
References: <592570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592570/commits/4d4b19fbb39e909e267ce8e6905ab1ac6fc32e92
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done by replacing text interpolation with a temporary bash array
---
 .../haskell-modules/generic-builder.nix       | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index a7681410f722..be37cbe3c2db 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -834,6 +834,7 @@ lib.fix (
         defaultConfigureFlags
         configureFlags
         buildFlags
+        haddockFlags
         ;
 
       # Note: the options here must be always added, regardless of whether the
@@ -871,7 +872,10 @@ lib.fix (
         find dist/build -exec touch -d '1970-01-01T00:00:00Z' {} +
       ''
       + ''
-        ${setupCommand} build ${buildTarget} $buildFlags
+        local -a haskellBuildFlagsArray
+        concatTo haskellBuildFlagsArray buildFlags
+
+        ${setupCommand} build ${buildTarget} "''${haskellBuildFlagsArray[@]}"
         runHook postBuild
       '';
 
@@ -895,22 +899,31 @@ lib.fix (
           "--test-wrapper=${testWrapperScript}"
           ${lib.escapeShellArgs (map (opt: "--test-option=${opt}") testFlags)}
         )
+        local -a haskellCheckFlagsArray
+        concatTo haskellCheckFlagsArray checkFlags checkFlagsArray
+
         export NIX_GHC_PACKAGE_PATH_FOR_TEST="''${NIX_GHC_PACKAGE_PATH_FOR_TEST:-$packageConfDir:}"
-        ${setupCommand} test ${testTargetsString} $checkFlags "''${checkFlagsArray[@]}"
+        ${setupCommand} test ${testTargetsString} "''${haskellCheckFlagsArray[@]}"
+
         runHook postCheck
       '';
 
       haddockPhase = ''
         runHook preHaddock
+
         ${optionalString (doHaddock && isLibrary) ''
+          local -a haddockFlagsArray
+          concatTo haddockFlagsArray haddockFlags
+
           ${setupCommand} haddock --html \
             ${optionalString doHoogle "--hoogle"} \
             ${optionalString doHaddockQuickjump "--quickjump"} \
             ${optionalString (isLibrary && hyperlinkSource) "--hyperlink-source"} \
             ${optionalString enableParallelBuilding "--haddock-option=-j$NIX_BUILD_CORES"} \
             --haddock-option=--no-tmp-comp-dir \
-            ${lib.concatStringsSep " " haddockFlags}
+            "''${haddockFlagsArray[@]}"
         ''}
+
         runHook postHaddock
       '';
 
