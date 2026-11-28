From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpufetch: fix cuda 13 build, modernize
Date: Sat, 28 Nov 2026 22:31:33 +0000
Message-ID: <594755.patch.ce9d3481efe2@nixpkgs.nixlore.dev>
In-Reply-To: <594755@nixpkgs.nixlore.dev>
References: <594755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594755/commits/ce9d3481efe22f257930e70151b25f6c1ee0e781
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gp/gpufetch/cuda-13.patch | 24 ++++++++++++++++++++++++
 pkgs/by-name/gp/gpufetch/package.nix   | 10 ++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpufetch/cuda-13.patch

diff --git a/pkgs/by-name/gp/gpufetch/cuda-13.patch b/pkgs/by-name/gp/gpufetch/cuda-13.patch
new file mode 100644
index 000000000000..3443ee24fba7
--- /dev/null
+++ b/pkgs/by-name/gp/gpufetch/cuda-13.patch
@@ -0,0 +1,24 @@
+--- a/src/cuda/cuda.cpp
++++ b/src/cuda/cuda.cpp
+@@ -76,7 +76,9 @@
+   struct memory* mem = (struct memory*) emalloc(sizeof(struct memory));
+
+   mem->size_bytes = (unsigned long long) prop.totalGlobalMem;
+-  mem->freq = prop.memoryClockRate * 0.001f;
++  int memoryClockRate = 0;
++  cudaDeviceGetAttribute(&memoryClockRate, cudaDevAttrMemoryClockRate, gpu->idx);
++  mem->freq = memoryClockRate * 0.001f;
+   mem->bus_width = prop.memoryBusWidth;
+   mem->clk_mul = guess_clock_multipilier(gpu, mem);
+   mem->type = guess_memtype_from_cmul_and_uarch(mem->clk_mul, gpu->arch);
+@@ -146,7 +148,9 @@
+     return NULL;
+   }
+
+-  gpu->freq = deviceProp.clockRate * 1e-3f;
++  int clockRate = 0;
++  cudaDeviceGetAttribute(&clockRate, cudaDevAttrClockRate, gpu->idx);
++  gpu->freq = clockRate * 1e-3f;
+   gpu->vendor = GPU_VENDOR_NVIDIA;
+   gpu->name = (char *) emalloc(sizeof(char) * (strlen(deviceProp.name) + 1));
+   strcpy(gpu->name, deviceProp.name);
diff --git a/pkgs/by-name/gp/gpufetch/package.nix b/pkgs/by-name/gp/gpufetch/package.nix
index 79a8e051a7a8..1e24327a7acb 100644
--- a/pkgs/by-name/gp/gpufetch/package.nix
+++ b/pkgs/by-name/gp/gpufetch/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gpufetch";
   version = "0.25";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Dr-Noob";
     repo = "gpufetch";
@@ -25,6 +28,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1j23h3TDxa2xu03o37fXfRL3XFYyhMWFGupAlkrYpBY=";
   };
 
+  patches = [
+    # CUDA 13 removed `cudaDeviceProp.clockRate` and `memoryClockRate`
+    # https://github.com/Dr-Noob/gpufetch/issues/66
+    ./cuda-13.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     installShellFiles
@@ -64,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Simple yet fancy GPU architecture fetching tool";
     homepage = "https://github.com/Dr-Noob/gpufetch";
+    changelog = "https://github.com/Dr-Noob/gpufetch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     mainProgram = "gpufetch";
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
