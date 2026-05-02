From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: support openVINO backend
Date: Sat, 02 May 2026 14:33:34 +0000
Message-ID: <515886.patch.2d8c44622dbf@nixpkgs.nixlore.dev>
In-Reply-To: <515886@nixpkgs.nixlore.dev>
References: <515886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515886/commits/2d8c44622dbf87e09c90a6306b2ad0af73995e5b
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ll/llama-cpp-openvino/package.nix |  5 +++
 pkgs/by-name/ll/llama-cpp/package.nix         | 39 ++++++++++++++++++-
 2 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ll/llama-cpp-openvino/package.nix

diff --git a/pkgs/by-name/ll/llama-cpp-openvino/package.nix b/pkgs/by-name/ll/llama-cpp-openvino/package.nix
new file mode 100644
index 000000000000..3803a36c0137
--- /dev/null
+++ b/pkgs/by-name/ll/llama-cpp-openvino/package.nix
@@ -0,0 +1,5 @@
+{ llama-cpp }:
+
+llama-cpp.override {
+  openVINOSupport = true;
+}
diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 57dc752361c1..90446e41d1f4 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -35,11 +35,19 @@
   metalSupport ? stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 && !openclSupport,
   vulkanSupport ? false,
   rpcSupport ? false,
+  openVINOSupport ? false,
   openssl,
   llama-cpp,
   shaderc,
   vulkan-headers,
   vulkan-loader,
+  openvino,
+  intel-compute-runtime,
+  opencl-headers,
+  khronos-ocl-icd-loader,
+  onetbb,
+  opencl-clhpp,
+  autoPatchelfHook,
   ninja,
 }:
 
@@ -75,6 +83,15 @@ let
     vulkan-headers
     vulkan-loader
   ];
+
+  openVINOBuildInputs = [
+    openvino
+    onetbb.dev
+    intel-compute-runtime
+    opencl-headers
+    khronos-ocl-icd-loader
+    opencl-clhpp
+  ];
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "llama-cpp";
@@ -98,6 +115,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [ ];
+  strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     cmake
@@ -110,6 +129,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ++ optionals cudaSupport [
     cudaPackages.cuda_nvcc
     autoAddDriverRunpath
+  ]
+  ++ optionals openVINOSupport [
+    openvino
+    autoPatchelfHook
   ];
 
   buildInputs =
@@ -118,6 +141,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     ++ optionals rocmSupport rocmBuildInputs
     ++ optionals blasSupport [ blas ]
     ++ optionals vulkanSupport vulkanBuildInputs
+    ++ optionals openVINOSupport openVINOBuildInputs
     ++ [ openssl ];
 
   npmRoot = "tools/server/webui";
@@ -131,6 +155,15 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     hash = finalAttrs.npmDepsHash;
   };
 
+  preBuild = optionals openVINOSupport ''
+    addAutoPatchelfSearchPath ${openvino}/runtime/lib/
+  '';
+
+  prePatch = optionals openVINOSupport ''
+    substituteInPlace ggml/src/ggml-openvino/CMakeLists.txt \
+      --replace-fail '${"\${OpenVINO_DIR}"}/../3rdparty/tbb/lib/cmake/TBB/' "${onetbb.dev}/lib/cmake/TBB/"
+  '';
+
   preConfigure = ''
     prependToVar cmakeFlags "-DLLAMA_BUILD_COMMIT:STRING=$(cat COMMIT)"
     pushd ${finalAttrs.npmRoot}
@@ -153,6 +186,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (cmakeBool "GGML_METAL" metalSupport)
     (cmakeBool "GGML_RPC" rpcSupport)
     (cmakeBool "GGML_VULKAN" vulkanSupport)
+    (cmakeBool "GGML_OPENVINO" openVINOSupport)
     (cmakeFeature "LLAMA_BUILD_NUMBER" finalAttrs.version)
   ]
   ++ optionals cudaSupport [
@@ -170,6 +204,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     # This is done so we can move rpc-server out of bin because llama.cpp doesn't
     # install rpc-server in their install target.
     (cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+  ]
+  ++ optionals openVINOSupport [
+    (cmakeFeature "OpenVINO_DIR" "${openvino}/runtime/cmake")
   ];
 
   # upstream plans on adding targets at the cmakelevel, remove those
@@ -182,7 +219,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     cp $src/include/llama.h $out/include/
 
   ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform && !openVINOSupport) ''
     installShellCompletion --cmd llama-server --bash <($out/bin/llama-server --completion-bash)
   ''
   + optionalString rpcSupport "cp bin/rpc-server $out/bin/llama-rpc-server";
