From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: disallow passing a custom config
Date: Fri, 31 Jul 2026 13:15:20 +0000
Message-ID: <547754.patch.9ef2ae85fe65@nixpkgs.nixlore.dev>
In-Reply-To: <547754@nixpkgs.nixlore.dev>
References: <547754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547754/commits/9ef2ae85fe65b5a068ceab0e4dff2589a07fa64c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix          |  2 +-
 pkgs/stdenv/default.nix                 |  1 +
 pkgs/stdenv/freebsd/default.nix         |  4 ++--
 pkgs/stdenv/generic/default.nix         | 27 ++++++++-----------------
 pkgs/stdenv/generic/make-derivation.nix | 11 +++++-----
 pkgs/stdenv/linux/default.nix           |  3 +--
 pkgs/stdenv/native/default.nix          |  3 +--
 pkgs/stdenv/nix/default.nix             |  4 +---
 8 files changed, 21 insertions(+), 34 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 83bf9cf58815..a1065720dded 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -19,11 +19,11 @@
     else
       throw "Unsupported platform for the Darwin stdenv"
   ),
+  genericStdenv,
 }:
 
 let
   inherit (localSystem) system;
-  genericStdenv = import ../generic { defaultConfig = config; };
 
   llvmVersion = "21"; # This needs to be updated when the default LLVM version is changed.
   sdkMajorVersion = lib.versions.major localSystem.darwinSdkVersion;
diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 56ae4538ea6a..2f6ff913ea28 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -24,6 +24,7 @@ let
   # custom stage; cross compilation uses replaceCrossStdenv instead.
   bootArgs = {
     inherit lib localSystem overlays;
+    genericStdenv = import ./generic { inherit config; };
     config =
       if useCrossStdenv || useCustomStdenv then removeAttrs config [ "replaceStdenv" ] else config;
   };
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 0192238b7ae8..807101a1e3fa 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -15,12 +15,12 @@
           or (throw "unsupported platform ${localSystem.system} for the pure FreeBSD stdenv");
     in
     files,
+  genericStdenv,
 }:
 
 let
-  genericStdenv = import ../generic { defaultConfig = config; };
-
   inherit (localSystem) system;
+
   mkExtraBuildCommands0 = cc: ''
     rsrc="$out/resource-root"
     mkdir "$rsrc"
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 6d78cc0f0c14..cc2a1b2ace34 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -1,19 +1,14 @@
 {
-  defaultConfig ? null,
-}@args:
+  config,
+}:
 let
   lib = import ../../../lib;
 
-  # By taking defaultConfig early, we can cache the result of calling
-  # make-derivation.nix with config, which leads to more memoisation between
-  # bootstrapping stages. We only have to re-call the file with another config
-  # if stdenv-overridable is actually called with config, otherwise we stick to
-  # defaultConfig. No stdenvs currently specify a non-default config, but we
-  # leave it open as a possibility.
-  makeDerivationFile = import ./make-derivation.nix lib;
-  makeDerivationFileWithConfig =
-    assert args ? defaultConfig;
-    makeDerivationFile args.defaultConfig;
+  # By taking `lib` and `config` early, we can cache the result of calling
+  # make-derivation.nix with them. This leads to more memoisation between
+  # bootstrapping stages. We still need to call with the current `stdenv` on
+  # each stage, but that's less important, as we've already cached what matters.
+  makeDerivationFile = import ./make-derivation.nix lib config;
 
   defaultNativeBuildInputs0 = [
     ../../build-support/setup-hooks/no-broken-symlinks.sh
@@ -53,7 +48,6 @@ let
       allowedRequisites ? null,
       extraAttrs ? { },
       overrides ? (self: super: { }),
-      config ? args.defaultConfig,
       disallowedRequisites ? [ ],
 
       # The `fetchurl' to use for downloading curl and its dependencies
@@ -95,12 +89,7 @@ let
 
       # The implementation of `mkDerivation`, parameterized with the final stdenv so we can tie the knot.
       # This is convenient to have as a parameter so the stdenv "adapters" work better
-      mkDerivationFromStdenv ?
-        let
-          makeDerivationWithConfig' =
-            if argsStdenv ? config then makeDerivationFile config else makeDerivationFileWithConfig;
-        in
-        stdenv: (makeDerivationWithConfig' stdenv).mkDerivation,
+      mkDerivationFromStdenv ? stdenv: (makeDerivationFile stdenv).mkDerivation,
     }:
 
     let
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 89d413931c1b..1484c578302e 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -6,7 +6,9 @@
 #
 # See https://github.com/NixOS/nixpkgs/pull/430969 for measurements.
 
-lib:
+# These are passed early before the boot stages are run, so we get as much ready
+# as possible with them alone
+lib: config:
 let
   # Lib attributes are inherited to the lexical scope for performance reasons.
   inherit (lib)
@@ -182,9 +184,7 @@ let
       ${if (attrs ? allowedRequisites) then "allowedRequisites" else null} =
         mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
     };
-in
-config:
-let
+
   doCheckByDefault = config.doCheckByDefault or false;
   structuredAttrsByDefault = config.structuredAttrsByDefault or false;
   inherit (config) enableParallelBuildingByDefault contentAddressedByDefault;
@@ -193,8 +193,9 @@ let
     inherit lib config;
   };
 in
+# This is passed on every stage, for frustrating splicing reasons (see #547754).
+# Anything that doesn't need stdenv should come before this to memoise properly
 stdenv:
-
 let
   inherit (import ../../build-support/lib/cmake.nix { inherit lib stdenv; }) makeCMakeFlags;
   inherit (import ../../build-support/lib/meson.nix { inherit lib stdenv; }) makeMesonFlags;
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index c0f33a9efde7..54c8a910924d 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -113,11 +113,10 @@
         );
     in
     (config.replaceBootstrapFiles or lib.id) files,
+  genericStdenv,
 }:
 
 let
-  genericStdenv = import ../generic { defaultConfig = config; };
-
   inherit (localSystem) system;
 
   isFromNixpkgs = pkg: !(isFromBootstrapFiles pkg);
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 1def78bcd6a9..aa5e78478427 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -3,11 +3,10 @@
   localSystem,
   config,
   overlays,
+  genericStdenv,
 }:
 
 let
-  genericStdenv = import ../generic { defaultConfig = config; };
-
   inherit (localSystem) system;
 
   shell =
diff --git a/pkgs/stdenv/nix/default.nix b/pkgs/stdenv/nix/default.nix
index a7de0d82ee56..96cdc9f5f0a7 100644
--- a/pkgs/stdenv/nix/default.nix
+++ b/pkgs/stdenv/nix/default.nix
@@ -4,11 +4,9 @@
   config,
   overlays,
   bootStages,
+  genericStdenv,
 }:
 
-let
-  genericStdenv = import ../generic { defaultConfig = config; };
-in
 bootStages
 ++ [
   (prevStage: {
