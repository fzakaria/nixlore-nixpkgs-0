From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvino: enable oneDNN for GPU
Date: Sun, 18 Oct 2026 15:35:58 +0000
Message-ID: <575642.patch.5278aebf8a80@nixpkgs.nixlore.dev>
In-Reply-To: <575642@nixpkgs.nixlore.dev>
References: <575642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575642/commits/5278aebf8a80c42f8beb997dcbc7883ca366db72
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable the oneDNN kernels required by fully-connected layers on Intel GPUs.

Assisted-by: oh-my-pi (openai-codex/gpt-6.1-sol, anthropic/claude-opus-5-5)
---
 pkgs/by-name/op/openvino/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 7a9bfef032fa..61d85723be15 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "ENABLE_INTEL_NPU" stdenv.hostPlatform.isx86_64)
     (cmakeBool "ENABLE_JS" false)
     (cmakeBool "ENABLE_LTO" (!stdenv.hostPlatform.isAarch64)) # LTO leaks SVE into generic code on ARM (SIGILL); upstream defaults it off there.
-    (cmakeBool "ENABLE_ONEDNN_FOR_GPU" false)
+    (cmakeBool "ENABLE_ONEDNN_FOR_GPU" true)
     (cmakeBool "ENABLE_OPENCV" true)
     (cmakeBool "ENABLE_OV_JAX_FRONTEND" false) # auto-patchelf could not satisfy dependency libopenvino_jax_frontend.so.2450
     (cmakeBool "ENABLE_PYTHON" true)
