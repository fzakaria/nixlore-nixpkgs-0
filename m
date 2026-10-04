From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/35] python3Packages.transformer-engine: enable NCCL EP only for Hopper and newer
Date: Sun, 04 Oct 2026 14:25:01 +0000
Message-ID: <570160.patch.304ee5fdf531@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/304ee5fdf53158abdf1351184eceee4ef3c2967f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NCCL EP requires compute capability 9.0 or newer; the build fails when it is
requested without such an architecture. Additionally, replace (rather than
drop) members of the 10.x and 12.x families with the head of their family, so
requesting only, e.g., 12.1 no longer produces an empty list of architectures.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../transformer-engine/default.nix            | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
index 150a76674106..a7fbb3cf24c3 100644
--- a/pkgs/development/python-modules/transformer-engine/default.nix
+++ b/pkgs/development/python-modules/transformer-engine/default.nix
@@ -48,7 +48,8 @@
   withJax ? true,
   withNvshmem ? false,
   withCusolvermp ? false,
-  withNcclEp ? true,
+  # NCCL EP requires Hopper (9.0) or newer.
+  withNcclEp ? lib.any (lib.flip lib.versionAtLeast "9.0") cudaCapabilities,
 }:
 
 let
@@ -62,7 +63,7 @@ let
     optionalString
     optionals
     strings
-    subtractLists
+    unique
     ;
   inherit (cudaPackages) backendStdenv flags;
 
@@ -72,16 +73,23 @@ let
     else
       "none";
 
-  cudaCapabilities' = subtractLists [
-    # Compilation will fail when providing those architectures:
-    #   error: static assertion failed with "Compiled for the generic architecture, while utilizing
-    #   family-specific features.
-    #   Please compile for smXXXf architecture instead of smXXX architecture."
-    # Providing 10.0 and 12.0 respectively is enough as the CMake file will automatically add the
-    # correct compilation flags for supporting those architectures.
-    "10.3"
-    "12.1"
-  ] cudaCapabilities;
+  # Compilation will fail when providing architectures which are members of a family other than its head:
+  #   error: static assertion failed with "Compiled for the generic architecture, while utilizing
+  #   family-specific features.
+  #   Please compile for smXXXf architecture instead of smXXX architecture."
+  # Providing the head of the family (10.0 or 12.0) is enough, as the CMake file automatically adds the family- and
+  # architecture-specific targets (100a, 103a, 107a, and 120f) which support them.
+  cudaCapabilities' = unique (
+    map (
+      cudaCapability:
+      {
+        "10.3" = "10.0";
+        "10.7" = "10.0";
+        "12.1" = "12.0";
+      }
+      .${cudaCapability} or cudaCapability
+    ) cudaCapabilities
+  );
 
 in
 buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
