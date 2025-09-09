From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tests.haskell.ghcWithPackages.regression-224542: make cross aware
Date: Tue, 09 Sep 2025 13:47:29 +0000
Message-ID: <441471.patch.49ac23d75d42@nixpkgs.nixlore.dev>
In-Reply-To: <441471@nixpkgs.nixlore.dev>
References: <441471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441471/commits/49ac23d75d420c9f9d27dcfbeb30971f1a760de4
X-GitHub-Login: sternenseemann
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
