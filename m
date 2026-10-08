From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nvidia-cutlass-dsl: use the CUTLASS DSLs license
Date: Thu, 08 Oct 2026 19:46:37 +0000
Message-ID: <571842.patch.cd93248a0455@nixpkgs.nixlore.dev>
In-Reply-To: <571842@nixpkgs.nixlore.dev>
References: <571842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571842/commits/cd93248a045555f8547b3ff39212421e585dc1fa
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nvidia-cutlass-dsl and nvidia-cutlass-dsl-libs-base wheels ship the
NVIDIA Software License Agreement for the NVIDIA CUTLASS DSLs (identical
to EULA.txt in NVIDIA/cutlass), not a generic redistributable license.
It permits redistributing only Python source files incorporated into an
application (section 1.1d) and otherwise forbids distribution (section
2.2), so the binary wheels are not redistributable.

Add lib.licenses.nvidiaCutlassDsl and accept it in
allowUnfreeCudaPredicate, so that packages depending on the CUTLASS DSL,
such as python3Packages.transformer-engine, evaluate with the CUDA
predicate instead of requiring allowUnfree.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 lib/licenses/licenses.nix                                 | 8 ++++++++
 pkgs/development/cuda-modules/_cuda/lib/cuda.nix          | 1 +
 .../nvidia-cutlass-dsl-libs-base/default.nix              | 2 +-
 .../python-modules/nvidia-cutlass-dsl/default.nix         | 2 +-
 4 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 8bb82110a372..786a9f65ff8a 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1259,6 +1259,14 @@ lib.mapAttrs mkLicense (
       redistributable = false;
     };
 
+    nvidiaCutlassDsl = {
+      shortName = "CUTLASS DSLs SLA";
+      fullName = "NVIDIA Software License Agreement for the NVIDIA CUTLASS DSLs";
+      url = "https://github.com/NVIDIA/cutlass/blob/main/EULA.txt";
+      free = false;
+      redistributable = false;
+    };
+
     nvidiaTensorrt = {
       shortName = "TensorRT EULA";
       fullName = "TensorRT SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
index 820ff539dcdc..58877330f929 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
@@ -127,6 +127,7 @@
         lib.licenses.nvidiaCudnn
         lib.licenses.nvidiaCusparse_lt
         lib.licenses.nvidiaCutensor
+        lib.licenses.nvidiaCutlassDsl
         lib.licenses.nvidiaTensorrt
         lib.licenses.nvidiaMath_sdk_sla
         lib.licenses.nvidiaCudaRedist
diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
index ef3ce5cc8f60..94db2b8b9417 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
@@ -190,7 +190,7 @@ buildPythonPackage {
     homepage = "https://github.com/NVIDIA/cutlass";
     changelog = "https://github.com/NVIDIA/cutlass/blob/v${version}/CHANGELOG.md";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfreeRedistributable; # NVIDIA Proprietary
+    license = lib.licenses.nvidiaCutlassDsl;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
index b2a39d7ff114..0daa0d5df1de 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
     description = "NVIDIA CUTLASS Python DSL";
     homepage = "https://github.com/NVIDIA/cutlass";
     changelog = "https://github.com/NVIDIA/cutlass/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.unfreeRedistributable; # NVIDIA Proprietary
+    license = lib.licenses.nvidiaCutlassDsl;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = lib.platforms.linux;
   };
