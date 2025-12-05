From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: support cross tests in checkPhase
Date: Fri, 05 Dec 2025 05:09:39 +0000
Message-ID: <468007.patch.9067423950df@nixpkgs.nixlore.dev>
In-Reply-To: <468007@nixpkgs.nixlore.dev>
References: <468007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468007/commits/9067423950df8dcc4a73ef2666d25ae269963cc5
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 0d488ed48ef2..6a017777fe37 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -580,6 +580,12 @@ let
     shouldSymlink = shouldAdd && doInstallIntermediates;
   };
 
+  testRunner =
+    "exec"
+    + lib.optionalString isCross (
+      " " + (if stdenv.hostPlatform.isGhcjs then "node" else crossSupport.emulator)
+    );
+
   # This is a script suitable for --test-wrapper of Setup.hs' test command
   # (https://cabal.readthedocs.io/en/3.12/setup-commands.html#cmdoption-runhaskell-Setup.hs-test-test-wrapper).
   # We use it to set some environment variables that the test suite may need,
@@ -602,7 +608,7 @@ let
       export GHC_PACKAGE_PATH="''${NIX_GHC_PACKAGE_PATH_FOR_TEST}"
     fi
 
-    exec "$@"
+    ${testRunner} "$@"
   '';
 
   testTargetsString =
