From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] stdenv: avoid reimporting bootstrap stages
Date: Sat, 18 Jul 2026 21:46:22 +0000
Message-ID: <543332.patch.196bcb0c7800@nixpkgs.nixlore.dev>
In-Reply-To: <543332@nixpkgs.nixlore.dev>
References: <543332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543332/commits/196bcb0c780013a9cb9f6409a3bf2820c2f019df
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select local bootstrap stages once and pass them to custom and cross stage composition.

Assisted-by: codex with gpt-5.6-sol-high
---
 pkgs/stdenv/cross/default.nix   | 14 +------
 pkgs/stdenv/custom/default.nix  | 16 +-------
 pkgs/stdenv/default.nix         | 70 ++++++++++++++++++++++-----------
 pkgs/test/top-level/default.nix | 16 ++++++++
 4 files changed, 64 insertions(+), 52 deletions(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index f2adc91e2bb1..64be14084b74 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -5,21 +5,9 @@
   config,
   overlays,
   crossOverlays,
+  bootStages,
 }:
 
-let
-  bootStages = import ../. {
-    inherit lib localSystem overlays;
-
-    crossSystem = localSystem;
-    crossOverlays = [ ];
-
-    # Ignore custom stdenvs when cross compiling for compatibility
-    # Use replaceCrossStdenv instead.
-    config = removeAttrs config [ "replaceStdenv" ];
-  };
-
-in
 lib.init bootStages
 ++ [
 
diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
index 4bbeb46433f5..5f8fedf5dceb 100644
--- a/pkgs/stdenv/custom/default.nix
+++ b/pkgs/stdenv/custom/default.nix
@@ -1,27 +1,13 @@
 {
-  lib,
   localSystem,
   crossSystem,
   config,
   overlays,
+  bootStages,
 }:
 
 assert crossSystem == localSystem;
 
-let
-  bootStages = import ../. {
-    inherit
-      lib
-      localSystem
-      crossSystem
-      overlays
-      ;
-    crossOverlays = [ ];
-    # Remove config.replaceStdenv to ensure termination.
-    config = removeAttrs config [ "replaceStdenv" ];
-  };
-
-in
 bootStages
 ++ [
 
diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 9e573477f290..76e441039b34 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -25,47 +25,69 @@ let
       overlays
       ;
   };
+
+  useCrossStdenv = crossSystem != localSystem || crossOverlays != [ ];
+  useCustomStdenv = !useCrossStdenv && (config.replaceStdenv or null) != null;
+
+  # Cross and custom stdenvs extend the local bootstrap stages. Keep
+  # replaceStdenv out of those stages so it is applied only by the appended
+  # custom stage; cross compilation uses replaceCrossStdenv instead.
+  bootArgs = commonArgs // {
+    crossSystem = if useCrossStdenv then localSystem else crossSystem;
+    config =
+      if useCrossStdenv || useCustomStdenv then removeAttrs config [ "replaceStdenv" ] else config;
+  };
+
   # The native (i.e., impure) build environment.  This one uses the
   # tools installed on the system outside of the Nix environment,
   # i.e., the stuff in /bin, /usr/bin, etc.  This environment should
   # be used with care, since many Nix packages will not build properly
   # with it (e.g., because they require GNU Make).
-  stagesNative = import ./native commonArgs;
+  stagesNative = import ./native bootArgs;
 
   # The Nix build environment.
-  stagesNix = import ./nix (commonArgs // { bootStages = stagesNative; });
+  stagesNix = import ./nix (bootArgs // { bootStages = stagesNative; });
 
-  stagesFreeBSD = import ./freebsd commonArgs;
+  stagesFreeBSD = import ./freebsd bootArgs;
 
   # On Linux systems, the standard build environment consists of Nix-built
   # instances glibc and the `standard' Unix tools, i.e., the Posix utilities,
   # the GNU C compiler, and so on.
-  stagesLinux = import ./linux commonArgs;
+  stagesLinux = import ./linux bootArgs;
+
+  stagesDarwin = import ./darwin bootArgs;
 
-  stagesDarwin = import ./darwin commonArgs;
+  bootStages =
+    if localSystem.isLinux then
+      stagesLinux
+    else if localSystem.isDarwin then
+      stagesDarwin
+    else
+      {
+        # switch
+        x86_64-solaris = stagesNix;
+        i686-cygwin = stagesNative;
+        x86_64-cygwin = stagesNative;
+        x86_64-freebsd = stagesFreeBSD;
+      }
+      .${localSystem.system} or stagesNative;
 
-  stagesCross = import ./cross (commonArgs // { inherit crossOverlays; });
+  stagesCross = import ./cross (commonArgs // { inherit crossOverlays bootStages; });
 
-  stagesCustom = import ./custom commonArgs;
+  stagesCustom = import ./custom {
+    inherit
+      localSystem
+      crossSystem
+      config
+      overlays
+      bootStages
+      ;
+  };
 
 in
-# Select the appropriate stages for the platform `system'.
-if crossSystem != localSystem || crossOverlays != [ ] then
+if useCrossStdenv then
   stagesCross
-# The `or null` fallback is needed for contexts that don't use the module system (e.g. tarball builds).
-else if (config.replaceStdenv or null) != null then
+else if useCustomStdenv then
   stagesCustom
-else if localSystem.isLinux then
-  stagesLinux
-else if localSystem.isDarwin then
-  stagesDarwin
-# misc special cases
 else
-  {
-    # switch
-    x86_64-solaris = stagesNix;
-    i686-cygwin = stagesNative;
-    x86_64-cygwin = stagesNative;
-    x86_64-freebsd = stagesFreeBSD;
-  }
-  .${localSystem.system} or stagesNative
+  bootStages
diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
index 87221deb0f58..cba4ad12a364 100644
--- a/pkgs/test/top-level/default.nix
+++ b/pkgs/test/top-level/default.nix
@@ -91,6 +91,7 @@ lib.recurseIntoAttrs {
         };
         config.replaceStdenv =
           { pkgs }:
+          assert !(pkgs.config ? replaceStdenv);
           pkgs.stdenv
           // {
             wasReplaced = true;
@@ -100,6 +101,21 @@ lib.recurseIntoAttrs {
     assert replacedPkgs.stdenv.wasReplaced;
     pkgs.emptyFile;
 
+  replaceStdenvIgnoredForCross =
+    let
+      crossPkgs = nixpkgsFun {
+        localSystem = {
+          system = "x86_64-linux";
+        };
+        crossSystem = {
+          system = "aarch64-linux";
+        };
+        config.replaceStdenv = _: throw "replaceStdenv must be ignored when cross compiling";
+      };
+    in
+    assert crossPkgs.stdenv.buildPlatform != crossPkgs.stdenv.hostPlatform;
+    pkgs.emptyFile;
+
   massRebuildVariantComposition =
     let
       variants = [
