From: "Ivet Galabova" <galabovaa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.highs-lp: fix with highs 1.16
Date: Mon, 16 Nov 2026 00:18:05 +0000
Message-ID: <588814.patch.882815c710fd@nixpkgs.nixlore.dev>
In-Reply-To: <588814@nixpkgs.nixlore.dev>
References: <588814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588814/commits/882815c710fd18b4faa6dad5062ed0fe69990986
X-GitHub-Login: galabovaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HiGHS 1.16 makes querying the solution of an infeasible model return
an error, so solving an infeasible model threw "Highs function failed"
instead of returning Nothing.

Apply the upstream patch, which checks the model status before querying
the solution:
https://hub.darcs.net/thielema/highs-lp/patch/2bd559ad5108c16e2ec9fa401d206ea20fa79889
---
 .../haskell-modules/configuration-common.nix  |  4 ++
 .../patches/highs-lp-highs-1.16.patch         | 43 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/highs-lp-highs-1.16.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 794b80889a33..6653d2224832 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -405,6 +405,10 @@ with haskellLib;
   # There are numerical tests on random data, that may fail occasionally
   lapack = dontCheck super.lapack;
 
+  # HiGHS >= 1.16 makes querying the solution of an infeasible model an error.
+  # https://hub.darcs.net/thielema/highs-lp/patch/2bd559ad5108c16e2ec9fa401d206ea20fa79889
+  highs-lp = appendPatch ./patches/highs-lp-highs-1.16.patch super.highs-lp;
+
   # fpr-calc test suite depends on random >= 1.3
   # see https://github.com/IntersectMBO/lsm-tree/issues/797
   bloomfilter-blocked =
diff --git a/pkgs/development/haskell-modules/patches/highs-lp-highs-1.16.patch b/pkgs/development/haskell-modules/patches/highs-lp-highs-1.16.patch
new file mode 100644
index 000000000000..fb3fbc8dd331
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/highs-lp-highs-1.16.patch
@@ -0,0 +1,43 @@
+diff -ru a/src/Numeric/HiGHS/LP/Private.hs b/src/Numeric/HiGHS/LP/Private.hs
+--- a/src/Numeric/HiGHS/LP/Private.hs
++++ b/src/Numeric/HiGHS/LP/Private.hs
+@@ -18,13 +18,14 @@
+ import qualified Data.Traversable as Trav
+ import Data.Array.Comfort.Storable (Array)
+ import Data.Foldable (for_)
++import Data.Maybe.HT (toMaybe)
+ import Data.Tuple.HT (mapPair)
+ 
+ import qualified Control.Monad.Trans.Reader as MR
+ import qualified Control.Monad.Trans.Cont as MC
+ import qualified Control.Applicative.HT as AppHT
+ import qualified Control.Functor.HT as FuncHT
+-import Control.Monad (guard, when)
++import Control.Monad (when)
+ import Control.Applicative (liftA2, liftA3)
+ 
+ import qualified Foreign.Marshal.Array.Guarded as ForeignArray
+@@ -242,7 +243,19 @@
+ 
+ examineStatus :: (Shape.C sh) =>
+    Query sh a -> sh -> Ptr Highs -> Highs.Status -> IO (ModelStatus, Maybe a)
+-examineStatus (Query query) shape model status =
+-   liftA2 (,) (fmap modelStatusFromC $ Highs.getModelStatus model) $
+-   Trav.for (guard (status /= Highs.statusError)) $ \() ->
+-      MR.runReaderT query (shape,model)
++examineStatus (Query query) shape model status = do
++   modelStatus <- Highs.getModelStatus model
++   {-
++   HiGHs considers a proof of infeasibility as success
++   and returns kHighsStatusOk.
++   However, in case of infeasibility we must not query a solution.
++   -}
++   result <-
++      Trav.traverse (MR.runReaderT query) $
++      toMaybe
++         (status /= Highs.statusError &&
++          modelStatus /= Highs.modelStatusInfeasible &&
++          modelStatus /= Highs.modelStatusUnboundedOrInfeasible)
++         (shape,model)
++
++   return (modelStatusFromC modelStatus, result)
