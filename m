From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nccl-tests: fix build with mpiSupport
Date: Wed, 04 Nov 2026 10:15:31 +0000
Message-ID: <583131.patch.caa82507e9fc@nixpkgs.nixlore.dev>
In-Reply-To: <583131@nixpkgs.nixlore.dev>
References: <583131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583131/commits/caa82507e9fcf5037f0d5f095875a86325d515de
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/packages/nccl-tests.nix      | 41 ++++++++++++++++++-
 1 file changed, 39 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nccl-tests.nix b/pkgs/development/cuda-modules/packages/nccl-tests.nix
index eb4290871530..24bfd686f93c 100644
--- a/pkgs/development/cuda-modules/packages/nccl-tests.nix
+++ b/pkgs/development/cuda-modules/packages/nccl-tests.nix
@@ -2,6 +2,7 @@
 # the names of dependencies from that package set directly to avoid evaluation errors
 # in the case redistributable packages are not available.
 {
+  autoAddDriverRunpath,
   backendStdenv,
   _cuda,
   cccl,
@@ -15,12 +16,20 @@
   mpi,
   mpiSupport ? false,
   nccl,
+  nccl-tests,
+  removeReferencesTo,
   which,
 }:
 let
   inherit (_cuda.lib) _mkMetaBroken;
   inherit (lib) licenses maintainers teams;
-  inherit (lib.attrsets) getBin getInclude getLib;
+  inherit (lib.attrsets)
+    getBin
+    getDev
+    getInclude
+    getLib
+    getOutput
+    ;
   inherit (lib.lists) optionals;
 in
 backendStdenv.mkDerivation (finalAttrs: {
@@ -35,7 +44,7 @@ backendStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nccl-tests";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-elcboLj+5NWbtOieMsj5skOUsozPPnde2Qs/XN8szwo=";
   };
 
@@ -50,6 +59,11 @@ backendStdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     which
     cuda_nvcc
+    removeReferencesTo
+  ]
+  ++ optionals mpiSupport [
+    # The GIN device API benchmarks link against libcuda (see env.NIX_LDFLAGS below).
+    autoAddDriverRunpath
   ];
 
   buildInputs = [
@@ -71,6 +85,14 @@ backendStdenv.mkDerivation (finalAttrs: {
   ]
   ++ optionals mpiSupport [ "MPI=1" ];
 
+  env = lib.optionalAttrs mpiSupport {
+    NIX_LDFLAGS = toString [
+      # With MPI, the GIN device API benchmarks (src/device_api/gin) are built too, and link with
+      # `-lcuda`: the stub at build time, the driver's libcuda.so.1 at run time.
+      "-L${getOutput "stubs" cuda_cudart}/lib/stubs"
+    ];
+  };
+
   enableParallelBuilding = true;
 
   installPhase = ''
@@ -82,6 +104,16 @@ backendStdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # Some binaries embed the path of an NCCL header (from `__FILE__`, e.g. in assertions), which
+  # would make NCCL's dev output a runtime dependency.
+  postFixup = ''
+    remove-references-to -t "${getDev nccl}" "$out"/bin/*
+  '';
+
+  disallowedRequisites = [
+    (getDev nccl)
+  ];
+
   passthru = {
     brokenAssertions = [
       {
@@ -90,6 +122,11 @@ backendStdenv.mkDerivation (finalAttrs: {
       }
     ];
 
+    tests = {
+      # Not built by default: keeps the extra MPI-only link step from regressing unnoticed.
+      withMpi = nccl-tests.override { mpiSupport = true; };
+    };
+
     updateScript = gitUpdater {
       inherit (finalAttrs) pname version;
       rev-prefix = "v";
