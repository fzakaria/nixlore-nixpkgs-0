From: =?utf-8?q?J=C3=A9r=C3=A9mie_Rodon?= <jeremie.rodon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-cpp: fix ROCm support by using GGML_HIP cmake flag
Date: Thu, 03 Sep 2026 08:02:10 +0000
Message-ID: <559420.patch.9aee03d851d2@nixpkgs.nixlore.dev>
In-Reply-To: <559420@nixpkgs.nixlore.dev>
References: <559420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559420/commits/9aee03d851d2b7ae4339c1983dfd8157c911391f
X-GitHub-Login: JeremieRodon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GGML_HIPBLAS flag does not exist (anymore?) upstream in ggml. It
is ignored and ROCm acceleration is not enabled. The GGML_HIP flag
matches the whisper.cpp README documentation and correctly enables ROCm
acceleration.

Tested locally with a Radeon RX 7900 XTX.
---
 pkgs/by-name/wh/whisper-cpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index 92cdc0e71576..02a5fbff8fb6 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -118,7 +118,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (cmakeBool "WHISPER_BUILD_EXAMPLES" true)
     (cmakeBool "GGML_CUDA" cudaSupport)
-    (cmakeBool "GGML_HIPBLAS" rocmSupport)
+    (cmakeBool "GGML_HIP" rocmSupport)
     (cmakeBool "GGML_VULKAN" vulkanSupport)
     (cmakeBool "WHISPER_SDL2" withSDL)
     (cmakeBool "GGML_LTO" true)
