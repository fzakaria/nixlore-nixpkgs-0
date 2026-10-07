From: "Jon Bergerandi" <jonbergerandi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llama-cpp: set GGML_BACKEND_DIR
Date: Wed, 07 Oct 2026 10:59:46 +0000
Message-ID: <571274.patch.0cfe0c13c215@nixpkgs.nixlore.dev>
In-Reply-To: <571274@nixpkgs.nixlore.dev>
References: <571274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571274/commits/0cfe0c13c215afea52c269dca76e8ccc2ea1588a
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libggml looks for its dynamically loaded backends next to the running
executable, so they are only found by llama-cpp's own programs. Point it
at the directory they are installed in, so that other packages linking
to this libggml (whisper-cpp, and ffmpeg-full through libwhisper) can
load them too. The backends stay in $out/bin.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ll/llama-cpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index d176bf4331c1..4478e61e2a11 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -193,6 +193,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     # * https://github.com/ggml-org/llama.cpp/blob/b46812de78f8fbcb6cf0154947e8633ebc78d9ac/ggml/src/ggml-backend-reg.cpp#L480-L486
     (cmakeBool "GGML_CPU_ALL_VARIANTS" true)
     (cmakeBool "GGML_BACKEND_DL" true)
+    # Let libggml find the backends when it is loaded from another package.
+    (cmakeFeature "GGML_BACKEND_DIR" "${placeholder "out"}/bin")
   ]
   ++ optionals cudaSupport [
     (cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
