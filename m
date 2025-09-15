From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stack: requires Cabal < 3.12
Date: Mon, 15 Sep 2025 11:42:24 +0000
Message-ID: <443130.patch.fbb0e10e5289@nixpkgs.nixlore.dev>
In-Reply-To: <443130@nixpkgs.nixlore.dev>
References: <443130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443130/commits/fbb0e10e528932d7097037767422573aafca6119
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Cabal prefers picking the newest available version of a package when
  configuring, so we need to explicitly pass --constraint since Cabal
  >= 3.12 is in bounds for the packages we want to use the older
  version for.

- stack's source files from the sdist have DOS line endings for some
  reason, so we need to a) convert the patch to DOS line endings and
  b) prevent patch(1) from implicitly converting the patch to unix
  line endings.

Alternative solution would be to build stack with GHC 9.8 which still has
Cabal == 3.10.*.
---
 .../haskell-modules/configuration-common.nix  | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3ec55b5c2df3..5ba528b9e583 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2198,6 +2198,67 @@ with haskellLib;
   );
   gi-gtk-declarative-app-simple = doJailbreak super.gi-gtk-declarative-app-simple;
 
+  # stack-3.7.1 requires Cabal < 3.12
+  stack =
+    if lib.versionOlder self.ghc.version "9.10" then
+      super.stack
+    else
+      lib.pipe
+        # to reduce rebuilds, don't override Cabal in the entire scope
+        ((super.stack.override { Cabal = self.Cabal_3_10_3_0; }).overrideScope (
+          self: super:
+          let
+            downgradeCabal =
+              drv:
+              lib.pipe drv [
+                # Since Cabal and Cabal-syntax are in the global package db, we can't
+                # remove them from the available packages. Instead, we pass a constraint.
+                (appendConfigureFlags [
+                  "--constraint=Cabal<3.12"
+                  "--constraint=Cabal-syntax<3.12"
+                ])
+                (addBuildDepends [
+                  self.Cabal-syntax_3_10_3_0
+                  self.Cabal_3_10_3_0
+                ])
+              ];
+          in
+          lib.mapAttrs (_: downgradeCabal) {
+            inherit (super)
+              hpack
+              hackage-security
+              pantry
+              rio-prettyprint
+              ;
+          }
+        ))
+        [
+          # In order to apply a patch to a file with DOS line endings with GNU patch(1),
+          # we need to use --binary with a patch that has DOS line endings.
+          (overrideCabal (drv: {
+            prePatch = ''
+              ${drv.prePatch or ""}
+               patchFlags="--binary -p1"
+            '';
+          }))
+          (appendPatch (
+            pkgs.fetchpatch {
+              postFetch = ''
+                sed -e 's/$/\r/' -i "$out"
+              '';
+              # Type equality operator warning and failure with text >= 2.1.2
+              # We filter out all Cabal related changes from this patch as Cabal bumps may change the behavior of stack.
+              name = "stack-ghc-9.10.patch";
+              url = "https://github.com/commercialhaskell/stack/commit/6a672dd12f25151707cf45e9823447334728d245.patch";
+              hash = "sha256-MVwYIvFwiuBx9r6QUR0dHejmsQxVI6KFoZlujSXYJPM=";
+              includes = [
+                "src/Stack/Prelude.hs"
+                "src/Stack/Types/CompilerBuild.hs"
+              ];
+            }
+          ))
+        ];
+
   # 2023-04-09: haskell-ci needs Cabal-syntax 3.10
   # 2024-03-21: pins specific version of ShellCheck
   # 2025-03-10: jailbreak, https://github.com/haskell-CI/haskell-ci/issues/771
