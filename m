From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.buildFromCabalSdist: add test, fix double-patch
Date: Sun, 28 Dec 2025 09:19:48 +0000
Message-ID: <474754.patch.5a38e15e6d31@nixpkgs.nixlore.dev>
In-Reply-To: <474754@nixpkgs.nixlore.dev>
References: <474754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474754/commits/5a38e15e6d31cb7570f1c852997cf0b6544d4a1b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

srcOnly applies patches, but the resulting derivation still had the
patches attribute, causing patchPhase to apply them again. Clear
patches after srcOnly to prevent double-application.
---
 .../haskell-modules/make-package-set.nix        | 16 ++++++++++++----
 .../haskell/cabalSdist/change-greeting.patch    |  8 ++++++++
 pkgs/test/haskell/cabalSdist/default.nix        | 17 +++++++++++++++++
 3 files changed, 37 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/test/haskell/cabalSdist/change-greeting.patch

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 0e0eeda26ad1..9578b0c3c861 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -695,10 +695,18 @@ package-set { inherit pkgs lib callPackage; } self
   */
   buildFromCabalSdist =
     pkg:
-    haskellLib.overrideSrc {
-      src = self.cabalSdist { src = pkgs.srcOnly pkg; };
-      version = pkg.version;
-    } pkg;
+    haskellLib.overrideCabal
+      (_: {
+        # Patches are already applied by srcOnly above, so clear them
+        # to avoid double-application.
+        patches = [ ];
+      })
+      (
+        haskellLib.overrideSrc {
+          src = self.cabalSdist { src = pkgs.srcOnly pkg; };
+          version = pkg.version;
+        } pkg
+      );
 
   /*
     Modify a Haskell package to add shell completion scripts for the
diff --git a/pkgs/test/haskell/cabalSdist/change-greeting.patch b/pkgs/test/haskell/cabalSdist/change-greeting.patch
new file mode 100644
index 000000000000..ef18b0aef9e0
--- /dev/null
+++ b/pkgs/test/haskell/cabalSdist/change-greeting.patch
@@ -0,0 +1,8 @@
+--- a/app/Main.hs
++++ b/app/Main.hs
+@@ -1,4 +1,4 @@
+ module Main where
+
+ main :: IO ()
+-main = putStrLn "Hello, Haskell!"
++main = putStrLn "Hello, Patched Haskell!"
diff --git a/pkgs/test/haskell/cabalSdist/default.nix b/pkgs/test/haskell/cabalSdist/default.nix
index 147602126ded..1da18146b9d6 100644
--- a/pkgs/test/haskell/cabalSdist/default.nix
+++ b/pkgs/test/haskell/cabalSdist/default.nix
@@ -7,6 +7,9 @@
 
 let
   localRaw = haskellPackages.callPackage ./generated.nix { };
+
+  # A patched variant to test that buildFromCabalSdist respects patches
+  localPatched = haskell.lib.appendPatches localRaw [ ./change-greeting.patch ];
 in
 lib.recurseIntoAttrs rec {
 
@@ -40,4 +43,18 @@ lib.recurseIntoAttrs rec {
         grep -v ${localRaw.src} $drvPath >/dev/null
         touch $out
       '';
+
+  # Test that buildFromCabalSdist respects patches applied to the package.
+  # The patch changes the greeting from "Hello, Haskell!" to "Hello, Patched Haskell!".
+  localPatchedFromCabalSdist = haskellPackages.buildFromCabalSdist localPatched;
+
+  patchRespected =
+    runCommand "patchRespected"
+      {
+        nativeBuildInputs = [ localPatchedFromCabalSdist ];
+      }
+      ''
+        ${lib.getExe localPatchedFromCabalSdist} | grep "Patched" >/dev/null
+        touch $out
+      '';
 }
