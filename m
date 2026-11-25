From: =?utf-8?q?J=C3=A9r=C3=A9mie_Rodon?= <jeremie.rodon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-cpp: fix ROCm support by using GGML_HIP cmake flag
Date: Wed, 25 Nov 2026 14:59:36 +0000
Message-ID: <593121.patch.d69abc69a9ab@nixpkgs.nixlore.dev>
In-Reply-To: <593121@nixpkgs.nixlore.dev>
References: <593121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593121/commits/d69abc69a9abb4e3256cd6f6d649829213236bdd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GGML_HIPBLAS flag does not exist (anymore?) upstream in ggml. It
is ignored and ROCm acceleration is not enabled. The GGML_HIP flag
matches the whisper.cpp README documentation and correctly enables ROCm
acceleration.

Tested locally with a Radeon RX 7900 XTX.

(cherry picked from commit 9aee03d851d2b7ae4339c1983dfd8157c911391f)
---
 pkgs/by-name/wh/whisper-cpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index 7d031fe3a93d..84494e15852c 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -127,7 +127,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (cmakeBool "WHISPER_BUILD_EXAMPLES" true)
     (cmakeBool "GGML_CUDA" cudaSupport)
-    (cmakeBool "GGML_HIPBLAS" rocmSupport)
+    (cmakeBool "GGML_HIP" rocmSupport)
     (cmakeBool "GGML_VULKAN" vulkanSupport)
     (cmakeBool "WHISPER_SDL2" withSDL)
     (cmakeBool "GGML_LTO" true)
