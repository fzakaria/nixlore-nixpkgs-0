From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/43] rocmPackages_10.half: init at 10.1
Date: Tue, 27 Oct 2026 04:25:58 +0000
Message-ID: <579519.patch.3997baabe147@nixpkgs.nixlore.dev>
In-Reply-To: <579519@nixpkgs.nixlore.dev>
References: <579519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579519/commits/3997baabe1477a6e82a566f5fdef67058e2ccbea
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.half copy from the previous commit to ROCm 10.1
and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  | 29 +++++++++++++++++++
 .../rocm-modules/10/half/default.nix          |  4 +--
 2 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 3356c1c61fdf..fc71188cf36b 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  config,
   callPackage,
   newScope,
   python3Packages,
+  openmpi,
   stdenv,
 }:
 
@@ -13,6 +15,7 @@ let
       inherit (self) llvm;
       origStdenv = stdenv;
       pyPackages = python3Packages;
+      openmpi-orig = openmpi;
       rocmClangStdenv = llvm.rocmClangStdenv;
     in
     {
@@ -72,11 +75,37 @@ let
       hipify = self.callPackage ./hipify {
         stdenv = origStdenv;
       };
+
+      # hsakmt was merged into rocm-runtime
+      hsakmt = self.rocm-runtime;
       rocprofiler-register = self.callPackage ./rocprofiler-register {
         inherit (llvm) clang;
       };
 
       roctracer = self.callPackage ./roctracer { };
+
+      half = self.callPackage ./half { };
+
+      # Even if config.rocmSupport is false we need rocmSupport true
+      # version of ucc/ucx in openmpi in this package set
+      openmpi = openmpi-orig.override (
+        prev:
+        let
+          ucx = prev.ucx.override {
+            enableCuda = false;
+            enableRocm = true;
+            rocmPackages = self;
+          };
+        in
+        {
+          inherit ucx;
+          ucc = prev.ucc.override {
+            enableCuda = false;
+            inherit ucx;
+          };
+        }
+      );
+      mpi = self.openmpi;
     }
   );
   scopeForArches =
diff --git a/pkgs/development/rocm-modules/10/half/default.nix b/pkgs/development/rocm-modules/10/half/default.nix
index 8541b82d596f..ae57c10d2cae 100644
--- a/pkgs/development/rocm-modules/10/half/default.nix
+++ b/pkgs/development/rocm-modules/10/half/default.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "half";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "half";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     hash = "sha256-If9O5BEeymsLN+C0drZsPSxEWXpJTxeDBGNHNXSumm4=";
   };
 
