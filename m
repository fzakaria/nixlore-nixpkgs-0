From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] haskellPackages: pass C compiler by store path instead of shell variables
Date: Tue, 24 Nov 2026 13:24:57 +0000
Message-ID: <592570.patch.29fa8c7e96db@nixpkgs.nixlore.dev>
In-Reply-To: <592570@nixpkgs.nixlore.dev>
References: <592570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592570/commits/29fa8c7e96db852e28ea8dfc2754a0516422d2cf
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In all sane cases, this will have the same behaviour as before.
If someone does in fact override the CC (or CC_FOR_BUILD) env variables,
this override does now not reach the haskell builder anymore.
---
 pkgs/development/haskell-modules/generic-builder.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 8e9cbc533f30..381f25a7aeb5 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -71,11 +71,11 @@ let
   # https://github.com/haskell/cabal/issues/6466 for details.
   cc =
     if stdenv.hasCC then
-      "$CC"
+      lib.getExe stdenv.cc
     else if stdenv.hostPlatform.isGhcjs then
       "${emscripten}/bin/emcc"
     else
-      "$CC_FOR_BUILD";
+      lib.getExe buildPackages.stdenv.cc;
 
   inherit (buildPackages)
     fetchurl
@@ -385,7 +385,7 @@ let
     (optionalString enableSeparateDocOutput "--docdir=${docdir "$doc"}")
   ]
   ++ optionals stdenv.hasCC [
-    "--with-gcc=$CC" # Clang won't work without that extra information.
+    "--with-gcc=${lib.getExe stdenv.cc}" # Clang won't work without that extra information.
   ]
   ++ [
     "--package-db=$packageConfDir"
@@ -509,7 +509,7 @@ let
   depsBuildBuild = [
     nativeGhc
   ]
-  # CC_FOR_BUILD may be necessary if we have no C preprocessor for the host
+  # buildPackages.stdenv.cc may be necessary if we have no C preprocessor for the host
   # platform. See crossCabalFlags above for more details.
   ++ lib.optionals (!stdenv.hasCC) [ buildPackages.stdenv.cc ];
   collectedToolDepends =
