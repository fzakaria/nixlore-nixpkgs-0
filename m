From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rccl: add rdma-core to runpath
Date: Fri, 04 Dec 2026 13:18:16 +0000
Message-ID: <597498.patch.64083ee71e5a@nixpkgs.nixlore.dev>
In-Reply-To: <597498@nixpkgs.nixlore.dev>
References: <597498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597498/commits/64083ee71e5ab8a85ee2fc7cafb2c79d67f9383e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RCCL dlopens libibverbs, libmlx5 and libionic to use InfiniBand/RoCE.
Without them in its runpath, it silently falls back to the socket transport
for inter-node communication.
cudaPackages.nccl already does the same.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/7/rccl/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/rocm-modules/7/rccl/default.nix b/pkgs/development/rocm-modules/7/rccl/default.nix
index 1dbcd0c84945..213cb6672e9e 100644
--- a/pkgs/development/rocm-modules/7/rccl/default.nix
+++ b/pkgs/development/rocm-modules/7/rccl/default.nix
@@ -20,6 +20,7 @@
   rocprofiler,
   rocprofiler-register,
   autoPatchelfHook,
+  rdma-core,
   buildTests ? false,
   gpuTargets ? (clr.localGpuTargets or [ ]),
   # for passthru.tests
@@ -74,6 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
     autoPatchelfHook # ASAN doesn't add rpath without this
   ];
 
+  # libibverbs, libmlx5 and libionic are dlopen'd rather than DT_NEEDED, so they would not reach
+  # the runpath. Losing them is quiet: RCCL logs at INFO and falls back to the socket transport.
+  # (autoPatchelfHook only applies runtimeDependencies to executables)
+  appendRunpaths = [ "${lib.getLib rdma-core}/lib" ];
+
   buildInputs = [
     rocm-smi
     fmt
