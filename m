From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: add accelerator platforms
Date: Wed, 14 Oct 2026 04:55:34 +0000
Message-ID: <573890.patch.37520f03460c@nixpkgs.nixlore.dev>
In-Reply-To: <573890@nixpkgs.nixlore.dev>
References: <573890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573890/commits/37520f03460c51eb6592be754dc72f11ad3ea5ce
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the accelerators.cuda, accelerators.rocm,
accelerators.levelZero, and accelerators.metal attrsets to the platform
configuration. These specify the available accelerator programming
interfaces.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 lib/systems/default.nix     | 31 +++++++++++++++++++++++++++++++
 pkgs/top-level/default.nix  | 34 ++++++++++++++++++++++++++++++++--
 pkgs/top-level/variants.nix | 32 ++++++++++++++++++++++++++++++++
 3 files changed, 95 insertions(+), 2 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d83906ae8c99..ea5cb971679f 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -103,6 +103,8 @@ let
       # TODO: deprecate args.rustc in favour of args.rust after 23.05 is EOL.
       rust = args.rust or args.rustc or { };
 
+      accelerators = args.accelerators or { };
+
       selectEmulator =
         pkgs:
         let
@@ -457,6 +459,35 @@ let
             abi = if hasPpc64UnsupportedGnuSuffix then final.parsed.abi.abi else "";
           };
 
+        accelerators = accelerators // {
+          cuda =
+            if accelerators ? cuda && accelerators.cuda != null then
+              {
+                # CUDA compute capability: https://developer.nvidia.com/cuda/gpus
+                capabilities = [ ];
+              }
+              // accelerators.cuda
+            else
+              null;
+          rocm =
+            if accelerators ? rocm && accelerators.rocm != null then
+              {
+                # https://rocm.docs.amd.com/projects/AMDMIGraphX/en/latest/dev/targets.html
+                targets = [ ];
+              }
+              // accelerators.rocm
+            else
+              null;
+          levelZero = if accelerators ? levelZero && accelerators.levelZero != null then { } else null;
+          metal =
+            if (accelerators ? metal && accelerators.metal != null) || final.isDarwin then { } else null;
+
+          hasCuda = final.accelerators.cuda != null;
+          hasRocm = final.accelerators.rocm != null;
+          hasLevelZero = final.accelerators.levelZero != null;
+          hasMetal = final.accelerators.metal != null;
+        };
+
         rust = rust // {
           platform =
             rust.platform or (
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index c00efe313abd..21972458d413 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -116,7 +116,37 @@ let
         ) x86_64DarwinDeprecationMessage
       );
 
-  localSystem = lib.systems.elaborate args.localSystem;
+  configAccelerators =
+    lib.optionalAttrs config.cudaSupport {
+      cuda = {
+        capabilities = config.cudaCapabilities;
+      };
+    }
+    // lib.optionalAttrs config.rocmSupport {
+      rocm = { };
+    };
+
+  elaborateWithConfigAccelerators =
+    system:
+    let
+      attrs = lib.systems.systemToAttrs system;
+      accelerators = attrs.accelerators or { };
+    in
+    lib.systems.elaborate (
+      if configAccelerators == { } then
+        system
+      else
+        attrs
+        // {
+          accelerators =
+            accelerators
+            // lib.mapAttrs (
+              name: value: if accelerators.${name} or null == null then value else accelerators.${name}
+            ) configAccelerators;
+        }
+    );
+
+  localSystem = elaborateWithConfigAccelerators args.localSystem;
 
   # Condition preserves sharing which in turn affects equality.
   #
@@ -132,7 +162,7 @@ let
   # inferred from the system double in `localSystem`.
   crossSystem =
     let
-      system = lib.systems.elaborate crossSystem0;
+      system = elaborateWithConfigAccelerators crossSystem0;
     in
     if crossSystem0 == null || lib.systems.equals system localSystem then localSystem else system;
 
diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index 0e0476285e93..d9a444b13798 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -88,6 +88,16 @@ self: super: {
       cudaSupport = false;
       rocmSupport = true;
     };
+    localSystem = stdenv.buildPlatform // {
+      accelerators = stdenv.buildPlatform.accelerators // {
+        cuda = null;
+      };
+    };
+    crossSystem = stdenv.hostPlatform // {
+      accelerators = stdenv.hostPlatform.accelerators // {
+        cuda = null;
+      };
+    };
   };
 
   # Full package set with cuda on rocm off
@@ -97,6 +107,16 @@ self: super: {
       cudaSupport = true;
       rocmSupport = false;
     };
+    localSystem = stdenv.buildPlatform // {
+      accelerators = stdenv.buildPlatform.accelerators // {
+        rocm = null;
+      };
+    };
+    crossSystem = stdenv.hostPlatform // {
+      accelerators = stdenv.hostPlatform.accelerators // {
+        rocm = null;
+      };
+    };
   };
 
   # `pkgsForCudaArch` maps each CUDA capability in _cuda.db.cudaCapabilityToInfo to a Nixpkgs variant configured for
@@ -116,6 +136,18 @@ self: super: {
           cudaForwardCompat = false;
           cudaCapabilities = [ cudaCapability ];
         };
+        localSystem = stdenv.buildPlatform // {
+          accelerators = stdenv.buildPlatform.accelerators // {
+            cuda.capabilities = [ cudaCapability ];
+            rocm = null;
+          };
+        };
+        crossSystem = stdenv.hostPlatform // {
+          accelerators = stdenv.hostPlatform.accelerators // {
+            cuda.capabilities = [ cudaCapability ];
+            rocm = null;
+          };
+        };
       };
     }) (lib.attrNames self._cuda.db.cudaCapabilityToInfo)
   );
