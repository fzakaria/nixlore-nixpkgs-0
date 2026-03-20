From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskell: Move development files into `dev` for libs
Date: Fri, 20 Mar 2026 16:19:35 +0000
Message-ID: <501668.patch.e8fbb80b28d0@nixpkgs.nixlore.dev>
In-Reply-To: <501668@nixpkgs.nixlore.dev>
References: <501668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501668/commits/e8fbb80b28d0fec1abddcc86134ad3e9a351e0d2
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The static libraries, the .hi and .hie files are only needed while building.

That basically only leaves the .so file(s) in the default output.

We need to ensure that $out does not reference `$dev` to avoid cyclic
dependencies, as `$dev` references `$out` naturally.
---
 pkgs/development/haskell-modules/generic-builder.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 298bdc371ce9..4145bf4fccb5 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -366,9 +366,12 @@ let
 
   defaultConfigureFlags = [
     "--verbose"
-    "--prefix=$out"
+    (if isLibrary then "--prefix=$dev" else "--prefix=$out")
     # Note: This must be kept in sync manually with mkGhcLibdir
     ("--libdir=\\$prefix/lib/\\$compiler" + lib.optionalString (ghc ? hadrian) "/lib")
+    (optionalString isLibrary (
+      "--dynlibdir=$out/lib/\\$compiler" + lib.optionalString (ghc ? hadrian) "/lib"
+    ))
     "--libsubdir=\\$abi/\\$libname"
     (optionalString enableSeparateDataOutput "--datadir=$data/share/${ghcNameWithPrefix}")
     (optionalString enableSeparateDocOutput "--docdir=${docdir "$doc"}")
@@ -925,7 +928,7 @@ lib.fix (
             remove-references-to -t $out ${optionalString isLibrary "-t $dev"} $x
           done
           mkdir -p $doc
-        ''}
+        ''}${optionalString isLibrary "find $out -type f -exec remove-references-to -t $dev '{}' +"}
         ${optionalString enableSeparateDataOutput "mkdir -p $data"}
 
         runHook postInstall
