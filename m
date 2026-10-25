From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cudaPackages.cutlass: fix the unit test build; add gpuCheck
Date: Sun, 25 Oct 2026 02:02:32 +0000
Message-ID: <578598.patch.4e2113cc3e60@nixpkgs.nixlore.dev>
In-Reply-To: <578598@nixpkgs.nixlore.dev>
References: <578598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578598/commits/4e2113cc3e6011c02676f4e5a1b8fee2ab122c58
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit tests use the utility headers in tools/util (the
cutlass_tools_util_includes target), which CMake only adds with
CUTLASS_ENABLE_TOOLS. With the tools disabled, building the tests failed
with "cutlass/util/device_memory.h: No such file or directory". Enable the
tools when doCheck is set, keeping the CUTLASS library (and so the
profiler) disabled unless enableTools is set.

Add passthru.gpuCheck, which enables doCheck, in place of the TODO.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/cuda-modules/packages/cutlass.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cutlass.nix b/pkgs/development/cuda-modules/packages/cutlass.nix
index 1e77f13c9c72..52d99e99c7eb 100644
--- a/pkgs/development/cuda-modules/packages/cutlass.nix
+++ b/pkgs/development/cuda-modules/packages/cutlass.nix
@@ -158,7 +158,10 @@ backendStdenv.mkDerivation (finalAttrs: {
 
     # NOTE: Both CUDNN and CUBLAS can be used by the examples and the profiler. Since they are large dependencies, they
     #       are disabled by default.
-    (cmakeBool "CUTLASS_ENABLE_TOOLS" enableTools)
+    # NOTE: The unit tests use the utility headers of tools/util (the cutlass_tools_util_includes target), which is only
+    #       added with the tools. The CUTLASS library (and so the profiler) stays off unless enableTools is set.
+    (cmakeBool "CUTLASS_ENABLE_TOOLS" (enableTools || finalAttrs.finalPackage.doCheck))
+    (cmakeBool "CUTLASS_ENABLE_LIBRARY" enableTools)
     (cmakeBool "CUTLASS_ENABLE_CUBLAS" enableTools)
     (cmakeBool "CUTLASS_ENABLE_CUDNN" enableTools)
 
@@ -206,8 +209,8 @@ backendStdenv.mkDerivation (finalAttrs: {
       # Skip pre-releases, such as v4.8.0dev
       ignoredVersions = "dev|rc";
     };
-    # TODO:
-    # tests.test = cutlass.overrideAttrs { doCheck = true; };
+    # Builds and runs the unit tests, which need a GPU.
+    gpuCheck = finalAttrs.finalPackage.overrideAttrs { doCheck = true; };
 
     # Include required architectures in compatibility check.
     # https://github.com/NVIDIA/cutlass/tree/main?tab=readme-ov-file#compatibility
