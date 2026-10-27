From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/78] ollama: use the rocm_v7_2 backend with ROCm 10
Date: Tue, 27 Oct 2026 04:27:21 +0000
Message-ID: <579527.patch.ffd85764c31f@nixpkgs.nixlore.dev>
In-Reply-To: <579527@nixpkgs.nixlore.dev>
References: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527/commits/ffd85764c31f86e3fdfca9f7d2f20fcf77a60db2
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmake/local.cmake only knows the rocm_v7_1 and rocm_v7_2 backend labels,
so deriving the label from the ROCm version fails with "Unknown ROCm
backend" on ROCm 10. The label only selects ollama's build preset; the
runner links the ROCm in buildInputs.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ol/ollama/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 2b33e30d15d7..f93a7fae6f00 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -259,13 +259,12 @@ goBuild (finalAttrs: {
       # ship without `libggml-cuda.so` and fall back to CPU at runtime.
       # The accepted values map to cmake/local.cmake's elseif chain
       # (cuda_v12 / cuda_v13 / rocm_v7_1 / rocm_v7_2 / vulkan / cuda_jetpack*).
-      rocmMajorVersion = lib.versions.major rocmPackages.clr.version;
-      rocmMinorVersion = lib.versions.minor rocmPackages.clr.version;
       llamaBackend =
         if enableCuda then
           "cuda_v${cudaMajorVersion}"
         else if enableRocm then
-          "rocm_v${rocmMajorVersion}_${rocmMinorVersion}"
+          # TODO: switch to a ROCm 10 backend once ollama has one.
+          "rocm_v7_2"
         else if enableVulkan then
           "vulkan"
         else
