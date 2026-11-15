From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.nccl-ep: 2.32.6-1 -> 0.3.0, fetch from nccl-extensions
Date: Sun, 15 Nov 2026 22:23:22 +0000
Message-ID: <588778.patch.6f0e75e9f70b@nixpkgs.nixlore.dev>
In-Reply-To: <588778@nixpkgs.nixlore.dev>
References: <588778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588778/commits/6f0e75e9f70b9393b26138326d0fbdd523afd904
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NCCL 2.32.6 moved contrib/nccl_ep to NVIDIA/nccl-extensions.

Now we fetch nccl-extensions-v0.2.0 release instead. It ships NCCL EP 0.3.0. The package now uses the library's own version instead of copying NCCL's.

Assisted-By: Claude Opus 5.5

Ref: #587421
---
 .../cuda-modules/packages/nccl-ep.nix          | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nccl-ep.nix b/pkgs/development/cuda-modules/packages/nccl-ep.nix
index 91523468cf58..49947e0110c1 100644
--- a/pkgs/development/cuda-modules/packages/nccl-ep.nix
+++ b/pkgs/development/cuda-modules/packages/nccl-ep.nix
@@ -4,6 +4,7 @@
   cudaAtLeast,
   cudaNamePrefix,
   cudaOlder,
+  fetchFromGitHub,
   lib,
 
   # nativeBuildInputs
@@ -31,8 +32,16 @@ in
 backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "nccl-ep";
-  inherit (nccl) src version;
-  sourceRoot = "${finalAttrs.src.name}/contrib/nccl_ep";
+  # NCCL EP is versioned separately from the nccl-extensions release that ships it.
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "nccl-extensions";
+    tag = "nccl-extensions-v0.2.0";
+    hash = "sha256-tGfi5pcADth2UAYhf3eoeKj+nspNsFVh5H2WOnsFE7Y=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/nccl_ep";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -59,7 +68,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     "LDFLAGS=-L${lib.getLib cuda_cudart}/lib/stubs"
     "NCCL_INCDIR=${lib.getInclude nccl}/include"
     "NCCL_LIBDIR=${lib.getLib nccl}/lib"
-    "NCCL_EP_BUILDDIR=${placeholder "out"}"
+    "BUILDDIR=${placeholder "out"}"
   ]
   ++ lib.optionals (epFlags.cudaCapabilities != [ ]) [ "NVCC_GENCODE=${epFlags.gencodeString}" ];
   buildFlags = [ "lib" ];
@@ -78,7 +87,8 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Expert-parallelism (MoE dispatch/combine) extension library for NCCL";
-    homepage = "https://github.com/NVIDIA/nccl/blob/master/contrib/nccl_ep/README.md";
+    homepage = "https://github.com/NVIDIA/nccl-extensions/tree/main/nccl_ep";
+    changelog = "https://github.com/NVIDIA/nccl-extensions/blob/${finalAttrs.src.tag}/nccl_ep/docs/release/RELEASE_NOTES_v${lib.versions.majorMinor finalAttrs.version}.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ thefossguy ];
     inherit (nccl.meta) platforms badPlatforms;
