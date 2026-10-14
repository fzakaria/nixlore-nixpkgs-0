From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/36] ollama: support ROCm >= 8 (map to rocm_v7_2 backend)
Date: Wed, 14 Oct 2026 04:44:13 +0000
Message-ID: <573885.patch.386f847733ca@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/386f847733cab9e9be84a6d3e66e1ede98145227
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ollama's cmake/local.cmake only defines the rocm_v7_1 (Windows) and
rocm_v7_2 (Linux) backend labels; the label is an upstream interface tag
decoupled from the actual ROCm toolchain version. With rocmPackages now
ROCm 10 the derived rocm_v10_1 would hit "Unknown ROCm backend", so map
any ROCm >= 8 to the version-agnostic Linux rocm_v7_2 build path (which
links our ROCm 10 libs). TODO: upstream an explicit rocm_v10 preset.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 pkgs/by-name/ol/ollama/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 779728a62562..38e3c054df3d 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -261,11 +261,27 @@ goBuild (finalAttrs: {
       # (cuda_v12 / cuda_v13 / rocm_v7_1 / rocm_v7_2 / vulkan / cuda_jetpack*).
       rocmMajorVersion = lib.versions.major rocmPackages.clr.version;
       rocmMinorVersion = lib.versions.minor rocmPackages.clr.version;
+      # cmake/local.cmake only defines ROCm backend labels rocm_v7_1 (Windows)
+      # and rocm_v7_2 (Linux); the two "currently share build settings" and the
+      # label is an upstream *interface tag*, deliberately decoupled from the
+      # actual ROCm toolchain version (which comes from rocmPackages via
+      # buildInputs + AMDGPU_TARGETS). Our rocmPackages is now ROCm 10, so the
+      # derived rocm_v10_0 would hit `Unknown ROCm backend` (no such preset).
+      # Map any ROCm >= 8 to the Linux rocm_v7_2 build path — the GGML_HIP
+      # runner it produces is version-agnostic and links our ROCm 10 libs.
+      # TODO: file an upstream ollama PR adding an explicit rocm_v10_0
+      # preset (llama/server/CMakePresets.json) + local.cmake branch, then drop
+      # this remap.
+      rocmLinuxBackend =
+        if lib.versionAtLeast rocmMajorVersion "8" then
+          "rocm_v7_2"
+        else
+          "rocm_v${rocmMajorVersion}_${rocmMinorVersion}";
       llamaBackend =
         if enableCuda then
           "cuda_v${cudaMajorVersion}"
         else if enableRocm then
-          "rocm_v${rocmMajorVersion}_${rocmMinorVersion}"
+          rocmLinuxBackend
         else if enableVulkan then
           "vulkan"
         else
