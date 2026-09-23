From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: fix build with gcc 16
Date: Wed, 23 Sep 2026 22:17:27 +0000
Message-ID: <566340.patch.d4f771274308@nixpkgs.nixlore.dev>
In-Reply-To: <566340@nixpkgs.nixlore.dev>
References: <566340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566340/commits/d4f771274308ecc95ecb437351e780c5e3573edd
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 implemented P0952R2, which changes the output of libstdc++'s
std::generate_canonical. Some of onnxruntime('s tests) rely on this old
behavior, so we restore the old behavior with the provided macro. Based
on a fix suggested by upstream.
---
 pkgs/by-name/on/onnxruntime/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 5f50f16cd487..b026d8844e22 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -300,6 +300,12 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "onnxruntime_USE_MIGRAPHX" rocmSupport)
     (lib.cmakeBool "onnxruntime_USE_COREML" coremlSupport)
     (lib.cmakeBool "onnxruntime_ENABLE_LTO" (!cudaSupport || cudaPackages.cudaOlder "12.8"))
+    # GCC 16 implemented P0952R2, which changes the output of libstdc++'s
+    # std::generate_canonical. Some of onnxruntime('s tests) rely on this old
+    # behavior, so we restore the old behavior with the provided macro. Based
+    # on a fix suggested by upstream at
+    # https://github.com/microsoft/onnxruntime/pull/31346#issuecomment-5688923246
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-D_GLIBCXX_USE_OLD_GENERATE_CANONICAL")
   ]
   ++ lib.optionals openvinoSupport [
     (lib.cmakeBool "onnxruntime_USE_OPENVINO" true)
