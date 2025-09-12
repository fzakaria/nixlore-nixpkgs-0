From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.haskell.shellFor: use srcOnly to extract pkgs
Date: Fri, 12 Sep 2025 11:40:21 +0000
Message-ID: <442344.patch.65c1ea5492a6@nixpkgs.nixlore.dev>
In-Reply-To: <442344@nixpkgs.nixlore.dev>
References: <442344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442344/commits/65c1ea5492a649482a3ba9234922109d773a8b87
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures patches and Hackage revisions are applied to the base
tarball which may be necessary in order for the packages to build in the
shell environment.
---
 pkgs/test/haskell/shellFor/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/test/haskell/shellFor/default.nix b/pkgs/test/haskell/shellFor/default.nix
index e91649233c91..c6dda7e16962 100644
--- a/pkgs/test/haskell/shellFor/default.nix
+++ b/pkgs/test/haskell/shellFor/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   writeText,
+  srcOnly,
   haskellPackages,
   cabal-install,
 }:
@@ -20,9 +21,9 @@
     sourceRoot=$(pwd)/scratch
     mkdir -p "$sourceRoot"
     cd "$sourceRoot"
-    tar -xf ${haskellPackages.constraints.src}
-    tar -xf ${haskellPackages.cereal.src}
-    cp ${writeText "cabal.project" "packages: constraints* cereal*"} cabal.project
+    cp -r "${srcOnly haskellPackages.constraints}" constraints
+    cp -r "${srcOnly haskellPackages.cereal}" cereal
+    cp ${writeText "cabal.project" "packages: constraints cereal"} cabal.project
   '';
   buildPhase = ''
     export HOME=$(mktemp -d)
