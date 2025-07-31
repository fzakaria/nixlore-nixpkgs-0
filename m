From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] top-level/all-packages.nix: fix formatting
Date: Thu, 31 Jul 2025 10:48:08 +0000
Message-ID: <429810.patch.5b0fd9602295@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/5b0fd96022957e7745bcb102aec454410592adfa
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7d84500ebd6..58df1d7aaf7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5452,19 +5452,18 @@ with pkgs;
   haskell = callPackage ./haskell-packages.nix { };
 
   haskellPackages =
-    dontRecurseIntoAttrs
-      (
-        # Prefer native-bignum to avoid linking issues with gmp;
-        # TemplateHaskell doesn't work with hadrian built GHCs yet
-        # https://github.com/NixOS/nixpkgs/issues/275304
-        if stdenv.hostPlatform.isStatic then
-          haskell.packages.native-bignum.ghc94
-        # JS backend can't use gmp
-        else if stdenv.hostPlatform.isGhcjs then
-          haskell.packages.native-bignum.ghc910
-        else
-          haskell.packages.ghc910
-      )
+    dontRecurseIntoAttrs (
+      # Prefer native-bignum to avoid linking issues with gmp;
+      # TemplateHaskell doesn't work with hadrian built GHCs yet
+      # https://github.com/NixOS/nixpkgs/issues/275304
+      if stdenv.hostPlatform.isStatic then
+        haskell.packages.native-bignum.ghc94
+      # JS backend can't use gmp
+      else if stdenv.hostPlatform.isGhcjs then
+        haskell.packages.native-bignum.ghc910
+      else
+        haskell.packages.ghc910
+    )
     // {
       __recurseIntoDerivationForReleaseJobs = true;
     };
@@ -5478,8 +5477,7 @@ with pkgs;
   # however, targetPackages won't be populated, so we need to fall back to the
   # plain, cross-compiled compiler (which is only theoretical at the moment).
   ghc =
-    targetPackages.haskellPackages.ghc or
-    (
+    targetPackages.haskellPackages.ghc or (
       # Prefer native-bignum to avoid linking issues with gmp;
       # TemplateHaskell doesn't work with hadrian built GHCs yet
       # https://github.com/NixOS/nixpkgs/issues/275304
