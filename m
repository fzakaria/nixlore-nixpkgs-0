From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] haskellPackages: refactor configureFlags to move shell variables into the script
Date: Tue, 24 Nov 2026 13:24:59 +0000
Message-ID: <592570.patch.8b9525afc7ee@nixpkgs.nixlore.dev>
In-Reply-To: <592570@nixpkgs.nixlore.dev>
References: <592570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592570/commits/8b9525afc7eefb5ed7acb4299e39ee19db7c7b93
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 492fc74e6347..dce47013baee 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -388,7 +388,6 @@ let
     "--with-gcc=${lib.getExe stdenv.cc}" # Clang won't work without that extra information.
   ]
   ++ [
-    "--package-db=$packageConfDir"
     (optionalString (
       enableSharedExecutables && stdenv.hostPlatform.isLinux
     ) "--ghc-option=-optl=-Wl,-rpath=${placeholder "out"}/${ghcLibdir}/${pname}-${version}")
@@ -396,7 +395,6 @@ let
       enableSharedExecutables && stdenv.hostPlatform.isDarwin
     ) "--ghc-option=-optl=-Wl,-headerpad_max_install_names")
     (optionalString enableParallelBuilding (makeGhcOptions [
-      "-j$NIX_BUILD_CORES"
       "+RTS"
       "-A64M"
       "-RTS"
@@ -717,7 +715,13 @@ lib.fix (
         mkdir -p $packageConfDir
 
         setupCompileFlags="${concatStringsSep " " setupCompileFlags}"
+
         configureFlags="${concatStringsSep " " defaultConfigureFlags} $configureFlags"
+        # Pass in configure flags that are only known at this phase
+        prependToVar configureFlags "--package-db=$packageConfDir"
+        ${optionalString enableParallelBuilding ''
+          prependToVar configureFlags "--ghc-option=-j$NIX_BUILD_CORES"
+        ''}
       ''
       # We build the Setup.hs on the *build* machine, and as such should only add
       # dependencies for the build machine.
