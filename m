From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onnx: enable ONNX_ML
Date: Thu, 02 Apr 2026 09:11:58 +0000
Message-ID: <505958.patch.6a4cf18e0b7b@nixpkgs.nixlore.dev>
In-Reply-To: <505958@nixpkgs.nixlore.dev>
References: <505958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505958/commits/6a4cf18e0b7ba2ee3cf160c8446a95d154a080d0
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnx/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onnx/package.nix b/pkgs/by-name/on/onnx/package.nix
index 106537c47162..d5eec863c95f 100644
--- a/pkgs/by-name/on/onnx/package.nix
+++ b/pkgs/by-name/on/onnx/package.nix
@@ -72,10 +72,9 @@ stdenv.mkDerivation (finalAttrs: {
     BUILD_SHARED_LIBS = if stdenv.hostPlatform.isDarwin then "0" else "1";
     ONNX_BUILD_PYTHON = "1";
     ONNX_BUILD_TESTS = if finalAttrs.doCheck then "1" else "0";
-    # ONNX_ML is enabled by default, so we must explicitly disable it.
+    # ONNX_ML is enabled by default.
     # See: https://github.com/onnx/onnx/blob/b751946c3d59a3c8358abcc0569b59e6ddb08cdd/CMakeLists.txt#L66-L73
-    # NOTE: If this is `true`, onnx-tensorrt fails to build due to missing protobuf files.
-    ONNX_ML = "0";
+    ONNX_ML = "1";
     ONNX_NAMESPACE = "onnx";
     ONNX_USE_PROTOBUF_SHARED_LIBS = "1";
 
