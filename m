From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] release.nix: use names of jobs instead of jobs
Date: Thu, 19 Nov 2026 16:32:00 +0000
Message-ID: <590515.patch.7ce03ecd1d75@nixpkgs.nixlore.dev>
In-Reply-To: <590515@nixpkgs.nixlore.dev>
References: <590515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590515/commits/7ce03ecd1d754f3291d954d52a8af3e5f259e5ed
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hydra failed to eval the `tested` job due to exceeding the memory limit
---
 nixos/release-combined.nix |  1 +
 pkgs/top-level/release.nix | 63 ++++++++++++++++++++++----------------
 2 files changed, 37 insertions(+), 27 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 601d86607de0..308a674c1072 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -48,6 +48,7 @@ rec {
     import ../pkgs/top-level/release.nix {
       inherit supportedSystems;
       nixpkgs = nixpkgsSrc;
+      jobsetPrefix = "nixpkgs";
     }
   );
 
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index a5fb30b2f817..e76860cc3777 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -33,6 +33,8 @@
   ],
   # Strip most of attributes when evaluating to spare memory usage
   scrubJobs ? true,
+  # Prefix to prepend for the aggregated channel blockers
+  jobsetPrefix ? null,
   # Attributes passed to nixpkgs. Don't build packages marked as unfree.
   nixpkgsArgs ? {
     config = {
@@ -77,21 +79,25 @@ let
   inherit (release-lib) mapTestOn pkgs;
 
   inherit (release-lib.lib)
-    collect
     concatLists
+    concatMap
     filter
     genAttrs
     hasInfix
     hasSuffix
     id
-    isDerivation
     ;
 
+  inherit (builtins) isNull;
+
   inherit (release-lib.lib.attrsets) unionOfDisjoint;
 
-  onSupported = x: map (system: x.${system}) supportedSystems;
-  onSupportedLinux = x: map (system: x.${system}) (filter (hasSuffix "-linux") supportedSystems);
-  onSupportedDarwin = x: map (system: x.${system}) (filter (hasSuffix "-darwin") supportedSystems);
+  prefixJob = x: "${if isNull jobsetPrefix then "" else "${jobsetPrefix}."}${x}";
+  onSupported = x: map (system: prefixJob "${x}.${system}") supportedSystems;
+  onSupportedLinux =
+    x: map (system: prefixJob "${x}.${system}") (filter (hasSuffix "-linux") supportedSystems);
+  onSupportedDarwin =
+    x: map (system: prefixJob "${x}.${system}") (filter (hasSuffix "-darwin") supportedSystems);
 
   nonPackageJobs = {
     tarball = import ./make-tarball.nix {
@@ -115,55 +121,58 @@ let
       constituents = concatLists [
         [
           # Published nixpkgs
-          jobs.tarball
+          (prefixJob "tarball")
           # Sanity
-          jobs.release-checks
+          (prefixJob "release-checks")
           # Hydra Debuging
-          jobs.metrics
+          (prefixJob "metrics")
           # Docs
-          jobs.manual
+          (prefixJob "manual")
         ]
         # Bootstrapping
-        (collect isDerivation jobs.stdenvBootstrapTools)
+        (concatMap (config: [
+          (prefixJob "stdenvBootstrapTools.${config}.build")
+          (prefixJob "stdenvBootstrapTools.${config}.test")
+        ]) bootstrapConfigs)
 
         # Lib
-        (onSupported jobs.tests.lib-tests)
-        (onSupported jobs.tests.pkgs-lib.formats-tests)
+        (onSupported "tests.lib-tests")
+        (onSupported "tests.pkgs-lib.formats-tests")
 
         # Core
-        (onSupported jobs.stdenv)
-        (onSupported jobs.nix)
-        (onSupported jobs.git)
+        (onSupported "stdenv")
+        (onSupported "nix")
+        (onSupported "git")
 
         # Depends on packages that need to be built on Linux
-        (onSupportedDarwin jobs.darwin.linux-builder)
+        (onSupportedDarwin "darwin.linux-builder")
 
         # Basic Language support
-        (onSupported jobs.cargo)
-        (onSupported jobs.go)
-        (onSupported jobs.python3)
+        (onSupported "cargo")
+        (onSupported "go")
+        (onSupported "python3")
 
         # Linux Kernel
-        (onSupportedLinux jobs.linux)
+        (onSupportedLinux "linux")
 
         # Docs
-        (onSupported jobs.pandoc)
+        (onSupported "pandoc")
 
         # Needed for support
-        (onSupported jobs.nix-info)
-        (onSupported jobs.nix-info-tested)
+        (onSupported "nix-info")
+        (onSupported "nix-info-tested")
 
         # Default Browser
-        (onSupportedLinux jobs.firefox-unwrapped)
+        (onSupportedLinux "firefox-unwrapped")
 
         # Default Editor
-        (onSupported jobs.nano)
+        (onSupported "nano")
 
         # Sanity check for GTK
-        (onSupported jobs.inkscape)
+        (onSupported "inkscape")
 
         # Sanity check for QT
-        (onSupported jobs.audacity)
+        (onSupported "audacity")
       ];
     };
 
