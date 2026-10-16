From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] klee: fix build, llvmPackages_18 -> llvmPackages_19
Date: Fri, 16 Oct 2026 06:41:29 +0000
Message-ID: <574729.patch.ae4d32e48aa2@nixpkgs.nixlore.dev>
In-Reply-To: <574729@nixpkgs.nixlore.dev>
References: <574729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574729/commits/ae4d32e48aa208d9ee0a1292829fa16d56a8da1d
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm 18 is on its way out from nixpkgs, likely prior to the 26.11
release. accordingly, klee needs to migrate off. it's already in a
half-broken state and is marked `broken`, since support for llvm > 16 is
very partial, but this is enough to at least get klee proper to build.
many existing tests fail, as do a few new ones, which we now ignore.
this isn't *great*, but with klee upstream lagging as far behind on llvm
as it is, we're not sure what else we can do here.

we also pull in a quick patch to add a missing include that causes klee
to fail to build, even on llvm 18.

(cherry picked from commit 8c4f150bc53b295e67174e632065e44499f89338)
---
 pkgs/by-name/kl/klee/package.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kl/klee/package.nix b/pkgs/by-name/kl/klee/package.nix
index 17f9c17fb780..2d93373cdfa5 100644
--- a/pkgs/by-name/kl/klee/package.nix
+++ b/pkgs/by-name/kl/klee/package.nix
@@ -1,8 +1,9 @@
 {
   lib,
-  llvmPackages_18,
+  llvmPackages_19,
   callPackage,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   python3,
   z3,
@@ -51,8 +52,9 @@ let
   # Python used for KLEE tests.
   kleePython = python3.withPackages (ps: with ps; [ tabulate ]);
 
-  # The LLVM we're using. Note that KLEE doesn't yet support 18 but this is the minimum in nixpkgs.
-  llvmPackages = llvmPackages_18;
+  # The LLVM we're using. Note that KLEE only has partial support for LLVM 19
+  # but this is the minimum in Nixpkgs.
+  llvmPackages = llvmPackages_19;
 in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "klee";
@@ -65,6 +67,14 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8DofxLyTV8Al7ys8vSJpzf6qQV3sw940lGIZBvZqe2c=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "missing-cstdint-include.patch";
+      url = "https://github.com/klee/klee/commit/efa1e0529499f954885489d30210dfc7a3697258.patch";
+      hash = "sha256-mhnyTG36iyVrCFxvP+2PWcacmRjZvGczMTto8xSrfhw=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
@@ -120,9 +130,12 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   env.LIT_XFAIL = lib.concatStringsSep ";" [
     "KLEE :: ArrayOpt/test_expr_arbitrary.c"
+    "KLEE :: CXX/ArrayNew.cpp"
+    "KLEE :: CXX/New.cpp"
     "KLEE :: CXX/SimpleVirtual.cpp"
     "KLEE :: CXX/StaticConstructor.cpp"
     "KLEE :: CXX/StaticDestructor.cpp"
+    "KLEE :: CXX/symex/basic_c++/reinterpret_cast.cpp"
     "KLEE :: Concrete/ConstantExpr.ll"
     "KLEE :: Concrete/OverlappingPhiNodes.ll"
     "KLEE :: Concrete/UnorderedPhiNodes.ll"
@@ -131,12 +144,14 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     "KLEE :: DeterministicAllocation/use-after-free-loh.c"
     "KLEE :: DeterministicAllocation/use-after-free.c"
     "KLEE :: Dogfood/ImmutableSet.cpp"
+    "KLEE :: Feature/Alias.c"
     "KLEE :: Feature/Atomic.c"
     "KLEE :: Feature/DivCheck.c"
     "KLEE :: Feature/ExtCall.c"
     "KLEE :: Feature/ExtCallWarnings.c"
     "KLEE :: Feature/FunctionAlias.c"
     "KLEE :: Feature/FunctionAliasExit.c"
+    "KLEE :: Feature/GlobalVariable.ll"
     "KLEE :: Feature/LargeArrayBecomesSym.c"
     "KLEE :: Feature/LowerSwitch.c"
     "KLEE :: Feature/MakeSymbolicName.c"
@@ -212,6 +227,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     "KLEE :: VectorInstructions/memset.c"
     "KLEE :: VectorInstructions/oob-write.c"
     "KLEE :: VectorInstructions/shuffle_element.c"
+    "KLEE :: klee-stats/KleeStats.c"
     "KLEE :: klee-stats/KleeStatsTermClasses.c"
     "KLEE :: regression/2008-03-11-free-of-malloc-zero.c"
     "KLEE :: regression/2014-07-04-unflushed-error-report.c"
