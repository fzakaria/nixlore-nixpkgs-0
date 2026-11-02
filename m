From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.sglang-kernel: fix parallel building
Date: Mon, 02 Nov 2026 02:35:51 +0000
Message-ID: <582056.patch.6ffca692c9e0@nixpkgs.nixlore.dev>
In-Reply-To: <582056@nixpkgs.nixlore.dev>
References: <582056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582056/commits/6ffca692c9e0aa2b550a86fc9f44976cf686cf93
X-GitHub-Login: kaashmonee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cab2d8a129c893f3e332bce6a450aea687179af2)
---
 .../python-modules/sglang-kernel/default.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/sglang-kernel/default.nix b/pkgs/development/python-modules/sglang-kernel/default.nix
index 81adf2ebb46e..7228d7d64360 100644
--- a/pkgs/development/python-modules/sglang-kernel/default.nix
+++ b/pkgs/development/python-modules/sglang-kernel/default.nix
@@ -119,8 +119,20 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_REPO-MSCCLPP" "${mscclpp}")
     (lib.cmakeBool "MSCCLPP_BUILD_PYTHON_BINDINGS" false)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_REPO-FLASHMLA" "${flashmla}")
+
+    # (lib.cmakeFeature "SGL_KERNEL_COMPILE_THREADS" "32")
   ];
 
+  # pkgs/by-name/cm/cmake/setup-hook.sh
+  preBuild = ''
+    if ! [[ -v enableParallelBuilding ]]; then
+      enableParallelBuilding=1
+    fi
+    if [[ "$enableParallelBuilding" -ne 0 ]]; then
+      export CMAKE_BUILD_PARALLEL_LEVEL=$NIX_BUILD_CORES
+    fi
+  '';
+
   # cannot find -lcuda: No such file or directory
   env.NIX_LDFLAGS = "-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs";
 
