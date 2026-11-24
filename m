From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] haskellPackages: refactor configureFlags to use placeholder function
Date: Tue, 24 Nov 2026 13:24:58 +0000
Message-ID: <592570.patch.ee20e8e24b37@nixpkgs.nixlore.dev>
In-Reply-To: <592570@nixpkgs.nixlore.dev>
References: <592570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592570/commits/ee20e8e24b37e96d1b1032516d34b1bfcabe13cb
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 381f25a7aeb5..492fc74e6347 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -295,7 +295,7 @@ let
   # the target dir for haddock documentation
   docdir = docoutput: docoutput + "/share/doc/" + pname + "-" + version;
 
-  binDir = if enableSeparateBinOutput then "$bin/bin" else "$out/bin";
+  binDir = "${placeholder (if enableSeparateBinOutput then "bin" else "out")}/bin";
 
   newCabalFileUrl = "mirror://hackage/${pname}-${version}/revision/${revision}.cabal";
   newCabalFile = fetchurl {
@@ -377,12 +377,12 @@ let
 
   defaultConfigureFlags = [
     "--verbose"
-    "--prefix=$out"
+    "--prefix=${placeholder "out"}"
     # Note: This must be kept in sync manually with mkGhcLibdir
     ("--libdir=\\$prefix/lib/\\$compiler" + lib.optionalString (ghc ? hadrian) "/lib")
     "--libsubdir=\\$abi/\\$libname"
-    (optionalString enableSeparateDataOutput "--datadir=$data/share/${ghcNameWithPrefix}")
-    (optionalString enableSeparateDocOutput "--docdir=${docdir "$doc"}")
+    (optionalString enableSeparateDataOutput "--datadir=${placeholder "data"}/share/${ghcNameWithPrefix}")
+    (optionalString enableSeparateDocOutput "--docdir=${docdir (placeholder "doc")}")
   ]
   ++ optionals stdenv.hasCC [
     "--with-gcc=${lib.getExe stdenv.cc}" # Clang won't work without that extra information.
@@ -391,7 +391,7 @@ let
     "--package-db=$packageConfDir"
     (optionalString (
       enableSharedExecutables && stdenv.hostPlatform.isLinux
-    ) "--ghc-option=-optl=-Wl,-rpath=$out/${ghcLibdir}/${pname}-${version}")
+    ) "--ghc-option=-optl=-Wl,-rpath=${placeholder "out"}/${ghcLibdir}/${pname}-${version}")
     (optionalString (
       enableSharedExecutables && stdenv.hostPlatform.isDarwin
     ) "--ghc-option=-optl=-Wl,-headerpad_max_install_names")
