From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] tests.haskell.ghcWithPackages.regression-224542: make cross aware
Date: Thu, 11 Sep 2025 17:06:27 +0000
Message-ID: <442100.patch.83295e30101e@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/83295e30101e3cfadd40a5c4776ca19a902e6d2b
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously, we can't run GHCi of a cross-compiler, but respecting targetPrefix
will give a more helpful error message:

    <command line>: not built for interactive use
---
 pkgs/test/haskell/ghcWithPackages/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/test/haskell/ghcWithPackages/default.nix b/pkgs/test/haskell/ghcWithPackages/default.nix
index e1140ae0b482..aedcac0d2c91 100644
--- a/pkgs/test/haskell/ghcWithPackages/default.nix
+++ b/pkgs/test/haskell/ghcWithPackages/default.nix
@@ -22,16 +22,19 @@ lib.recurseIntoAttrs {
 
   # See: https://github.com/NixOS/nixpkgs/pull/224542
   regression-224542 =
+    let
+      ghc = haskellPackages.ghcWithPackages (hsPkgs: [
+        hsPkgs.hspec
+      ]);
+    in
     runCommand "regression-224542"
       {
-        buildInputs = [
-          (haskellPackages.ghcWithPackages (hsPkgs: [
-            hsPkgs.hspec
-          ]))
+        nativeBuildInputs = [
+          ghc
         ];
       }
       ''
-        ghc --interactive \
+        ${ghc.targetPrefix}ghc --interactive \
           -Werror=unrecognised-warning-flags \
           -Werror=missed-extra-shared-lib \
           2>&1 \
