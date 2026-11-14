From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: disallow references to check inputs
Date: Sat, 14 Nov 2026 23:44:54 +0000
Message-ID: <588399.patch.c2a3f690f1b0@nixpkgs.nixlore.dev>
In-Reply-To: <588399@nixpkgs.nixlore.dev>
References: <588399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588399/commits/c2a3f690f1b0eb42414c97f2549e2b7759537781
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check inputs should only be used for checkPhase/installCheckPhase and
not become part of the built derivation. Enforce using
disallowedReferences if strictDeps is enabled.
---
 pkgs/stdenv/generic/make-derivation.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/config.nix               |  4 ++++
 pkgs/top-level/variants.nix             |  5 +++++
 3 files changed, 34 insertions(+)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 89d413931c1b..2199be31cf47 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -354,6 +354,8 @@ let
   # TODO(@Ericson2314): Make always true and remove / resolve #178468
   defaultStrictDeps = if config.strictDepsByDefault then true else hostPlatform != buildPlatform;
 
+  defaultDisallowCheckInputReferences = config.disallowCheckInputReferencesByDefault;
+
   canExecuteHostOnBuild = buildPlatform.canExecute hostPlatform;
   defaultHardeningFlags = stdenv.cc.defaultHardeningFlags or knownHardeningFlags;
   hostSuffixNecessary = hostPlatform != buildPlatform && stdenvHasCC;
@@ -431,6 +433,8 @@ let
       # TODO(@Ericson2314): Make always true and remove / resolve #178468
       strictDeps ? defaultStrictDeps,
 
+      disallowCheckInputReferences ? defaultDisallowCheckInputReferences && !isStatic,
+
       enableParallelBuilding ? enableParallelBuildingByDefault,
 
       separateDebugInfo ? false,
@@ -866,6 +870,10 @@ let
             let
               attrsOutputChecks = makeOutputChecks attrs;
               attrsOutputChecksFiltered = filterAttrs (_: v: v != null) attrsOutputChecks;
+              checkInputs' = checkInputs ++ nativeCheckInputs;
+              installCheckInputs' = installCheckInputs ++ nativeInstallCheckInputs;
+              anyDisallowedCheckInputs = doCheck && checkInputs' != [ ];
+              anyDisallowedInstallCheckInputs = doInstallCheck && installCheckInputs' != [ ];
             in
             # to avoid the listToAttrs in most common situations, we replicate
             # what it would produce for most derivations. this can be improved
@@ -875,6 +883,7 @@ let
               !attrs ? outputs
               && !attrs ? outputChecks
               && (attrsOutputChecks == { } || attrsOutputChecksFiltered == { })
+              && (disallowCheckInputReferences -> !anyDisallowedCheckInputs && !anyDisallowedInstallCheckInputs)
             then
               if separateDebugInfo' then debugCachedOutputChecks else cachedOutputChecks
             else
@@ -886,6 +895,22 @@ let
                       raw = zipAttrsWith (_: concatLists) [
                         attrsOutputChecksFiltered
                         (makeOutputChecks (attrs.outputChecks.${name} or { }))
+                        (
+                          if disallowCheckInputReferences && anyDisallowedCheckInputs then
+                            {
+                              disallowedReferences = map unsafeDerivationToUntrackedOutpath checkInputs';
+                            }
+                          else
+                            { }
+                        )
+                        (
+                          if disallowCheckInputReferences && anyDisallowedInstallCheckInputs then
+                            {
+                              disallowedReferences = map unsafeDerivationToUntrackedOutpath installCheckInputs';
+                            }
+                          else
+                            { }
+                        )
                       ];
                     in
                     # separateDebugInfo = true will put all sorts of files in
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 4fc6dea92528..8ca97f523e0b 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -217,6 +217,10 @@ let
       feature = "set `__structuredAttrs` to true by default";
     };
 
+    disallowCheckInputReferencesByDefault = mkMassRebuild {
+      feature = "set `disallowCheckInputReferences` to true by default";
+    };
+
     enableParallelBuildingByDefault = mkMassRebuild {
       feature = "set `enableParallelBuilding` to true by default";
     };
diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index f8ec6b34991b..923b75dba67d 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -171,4 +171,9 @@ self: super: {
       structuredAttrsByDefault = true;
     };
   };
+  pkgsStrictCheckInputs = nixpkgsFun {
+    config = super.config // {
+      disallowCheckInputReferencesByDefault = true;
+    };
+  };
 }
