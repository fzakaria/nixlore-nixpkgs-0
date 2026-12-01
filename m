From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghc948: use structured attrs
Date: Tue, 01 Dec 2026 02:45:04 +0000
Message-ID: <595914.patch.3a1c8cad5841@nixpkgs.nixlore.dev>
In-Reply-To: <595914@nixpkgs.nixlore.dev>
References: <595914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595914/commits/3a1c8cad5841f15d75d1459e96c678dd3dcdfabb
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/ghc/common-llvm-patches.nix     | 37 +++++++++----------
 .../ghc/common-make-native-bignum.nix         |  1 +
 2 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-llvm-patches.nix b/pkgs/development/compilers/ghc/common-llvm-patches.nix
index 999e77f44ad4..cfd5e2be5234 100644
--- a/pkgs/development/compilers/ghc/common-llvm-patches.nix
+++ b/pkgs/development/compilers/ghc/common-llvm-patches.nix
@@ -29,12 +29,10 @@
   ./ghc-9.4-llvm-fix-version-detection.patch
 ]
 
-++ lib.optionals (lib.versionOlder version "9.8") [
-  (
-    # The upstream backport of !13763 in 9.6.7 removed an unused import
-    # that is required by the next series.
-    if lib.versionOlder version "9.6" then null else ./ghc-9.6-llvm-restore-import.patch
-  )
+# The upstream backport of !13763 in 9.6.7 removed an unused import
+# that is required by the next series.
+++ lib.optionals (lib.versionAtLeast version "9.6" && lib.versionOlder version "9.8") [
+  ./ghc-9.6-llvm-restore-import.patch
 ]
 
 ++ lib.optionals (lib.versionOlder version "9.10") [
@@ -59,19 +57,20 @@
         hash = "sha256-NDMGNc0PYpWJUW+nI2YvMsBOWRIfNix4oWHQZAIxrVY=";
       }
   )
-  (
-    # `GHC.Driver.DynFlags` was not split out until 9.8, so this can be
-    # omitted with no functional effect on the rest of the series on
-    # earlier versions.
-    if lib.versionOlder version "9.8" then
-      null
-    else
-      fetchpatch {
-        name = "ghc-9.8-move-feature-predicates-to-dynflags.patch";
-        url = "https://gitlab.haskell.org/ghc/ghc/-/commit/86ce92a2f81a04aa980da2891d0e300cb3cb7efd.patch";
-        hash = "sha256-SzJgzq4b5wAMPz+/QSa67iSOxB2enqejvV0lsF0+9L8=";
-      }
-  )
+]
+
+# `GHC.Driver.DynFlags` was not split out until 9.8, so this can be
+# omitted with no functional effect on the rest of the series on
+# earlier versions.
+++ lib.optionals (lib.versionAtLeast version "9.8" && lib.versionOlder version "9.10") [
+  (fetchpatch {
+    name = "ghc-9.8-move-feature-predicates-to-dynflags.patch";
+    url = "https://gitlab.haskell.org/ghc/ghc/-/commit/86ce92a2f81a04aa980da2891d0e300cb3cb7efd.patch";
+    hash = "sha256-SzJgzq4b5wAMPz+/QSa67iSOxB2enqejvV0lsF0+9L8=";
+  })
+]
+
+++ lib.optionals (lib.versionOlder version "9.10") [
   (fetchpatch {
     name = "ghc-9.4-llvm-add-module-flag-metadata-infra.patch";
     url = "https://gitlab.haskell.org/ghc/ghc/-/commit/a6a3874276ced1b037365c059dcd0a758e813a5b.patch";
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index 8ac5c6ecb01e..dff119b34bbd 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -280,6 +280,7 @@ stdenv.mkDerivation (
       inherit url sha256;
     };
 
+    __structuredAttrs = true;
     enableParallelBuilding = true;
 
     outputs = [
