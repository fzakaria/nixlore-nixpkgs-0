From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.flashinfer-python: 0.7.2.post1 -> 0.7.3
Date: Wed, 04 Nov 2026 23:26:27 +0000
Message-ID: <583378.patch.dfbe284fc621@nixpkgs.nixlore.dev>
In-Reply-To: <583378@nixpkgs.nixlore.dev>
References: <583378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583378/commits/dfbe284fc621b80f5c649c0708d408214f86276a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flashinfer-ai/flashinfer/compare/v0.7.2.post1...v0.7.3

Changelog: https://github.com/flashinfer-ai/flashinfer/releases/tag/v0.7.3
---
 .../flashinfer-cubin/default.nix              | 35 +++++++++++++++++++
 .../flashinfer-jit-cache/default.nix          |  9 ++++-
 .../flashinfer-python/default.nix             |  4 +--
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 47 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/flashinfer-cubin/default.nix

diff --git a/pkgs/development/python-modules/flashinfer-cubin/default.nix b/pkgs/development/python-modules/flashinfer-cubin/default.nix
new file mode 100644
index 000000000000..7d2fe1cdf46f
--- /dev/null
+++ b/pkgs/development/python-modules/flashinfer-cubin/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  config,
+  buildPythonPackage,
+  flashinfer-python,
+  fetchurl,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "flashinfer-cubin";
+  # FlashInfer ignores a mismatched one. Bumping flashinfer-python changes the URL: update the hash.
+  inherit (flashinfer-python) version;
+  format = "wheel";
+
+  # Not on PyPI. Listed on https://flashinfer.ai/whl/flashinfer-cubin/ (1.5 GiB, every architecture)
+  src = fetchurl {
+    url = "https://github.com/flashinfer-ai/flashinfer/releases/download/v${finalAttrs.version}/flashinfer_cubin-${finalAttrs.version}-py3-none-any.whl";
+    hash = "sha256-EVuWBl+i3MFnTHT8sFROwokKb6SoUZsiUdH2qz14AJM=";
+  };
+
+  pythonImportsCheck = [ "flashinfer_cubin" ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Precompiled cubins for FlashInfer";
+    homepage = "https://github.com/flashinfer-ai/flashinfer";
+    inherit (flashinfer-python.meta) changelog;
+    broken = !config.cudaSupport;
+    license = lib.licenses.asl20;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    teams = [ lib.teams.cuda ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
index 77d54dfdc76d..b479651d13a1 100644
--- a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
+++ b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
@@ -18,6 +18,7 @@
   cudaPackages,
 
   # dependencies
+  flashinfer-cubin,
   flashinfer-python,
 
   # passthru
@@ -73,6 +74,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     CUDA_HOME = flashinfer-python.cudaHome;
     # Dependencies of the shim: one `flashinfer-jit-cache-smXX` provider per architecture
     FLASHINFER_JIT_CACHE_PROVIDER_ARCHS = lib.concatStringsSep " " cudaCapabilities;
+    # The trtllm-gen/DeepGEMM artifacts come from `flashinfer-cubin`: fail early if one is missing
+    # instead of retrying to download it in the sandbox
+    FLASHINFER_NO_DOWNLOAD = "1";
   };
   # Exposed as a bash array (`__structuredAttrs`) to build one provider per architecture
   inherit cudaCapabilities;
@@ -115,6 +119,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   hardeningDisable = [ "bindnow" ];
 
   dependencies = [
+    # Provides the trtllm-gen/DeepGEMM artifacts (headers, checksums.txt and cubins), both when
+    # building the AOT modules and at runtime
+    flashinfer-cubin
     flashinfer-python
   ];
 
@@ -165,7 +172,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     broken = !cudaSupport;
     description = "Pre-compiled JIT cache for FlashInfer";
     homepage = "https://github.com/flashinfer-ai/flashinfer/tree/main/flashinfer-jit-cache";
-    changelog = "https://github.com/flashinfer-ai/flashinfer/releases/tag/${finalAttrs.src.tag}";
+    inherit (flashinfer-python.meta) changelog;
     license = lib.licenses.asl20;
     teams = [ lib.teams.cuda ];
     maintainers = with lib.maintainers; [ GaetanLepage ];
diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
index e5d618e54206..4a7ab2efe044 100644
--- a/pkgs/development/python-modules/flashinfer-python/default.nix
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -49,7 +49,7 @@
 
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "flashinfer-python";
-  version = "0.7.2.post1";
+  version = "0.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -57,7 +57,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "flashinfer";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-a63PMJ/OE9214w7Alj+RTcMZhJ3aqqQeHFTNmfWaH0s=";
+    hash = "sha256-guOI+9MMisB/uvmLF5Gg7ZCJ8YLnGirJ867nz0AMnxo=";
   };
 
   build-system = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f2f454aa1514..f743e7fc0b01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6279,6 +6279,8 @@ self: super: with self; {
 
   flash-mla = callPackage ../development/python-modules/flash-mla { };
 
+  flashinfer-cubin = callPackage ../development/python-modules/flashinfer-cubin { };
+
   flashinfer-jit-cache = callPackage ../development/python-modules/flashinfer-jit-cache { };
 
   flashinfer-python = callPackage ../development/python-modules/flashinfer-python { };
