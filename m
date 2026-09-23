From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] openvino: build cpu plugin on aarch64-linux
Date: Wed, 23 Sep 2026 07:03:34 +0000
Message-ID: <566094.patch.61d7bf9e9796@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/61d7bf9e9796a5c451dd8c7c53dd2f5c950aacad
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to substitute the gcc-ar and gcc-ranlib path as otherwise the
build scripts for ARM ComputeLibrary are finding the wrong ar/ranlib
executables which breaks at link time.
---
 pkgs/by-name/op/openvino/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 8946009c1340..65acf6a9453e 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -94,6 +94,17 @@ stdenv.mkDerivation (finalAttrs: {
     ./cmake-install-paths.patch
   ];
 
+  # Fix arm computelib ar/ranlib toolchain paths for LTO awareness
+  postPatch = ''
+    substituteInPlace src/plugins/intel_cpu/thirdparty/ComputeLibrary/SConstruct \
+      --replace-fail \
+        "env['AR'] = toolchain_prefix + \"ar\"" \
+        "env['AR'] = \"${lib.getExe' stdenv.cc.cc "gcc-ar"}\"" \
+      --replace-fail \
+        "env['RANLIB'] = toolchain_prefix + \"ranlib\"" \
+        "env['RANLIB'] = \"${lib.getExe' stdenv.cc.cc "gcc-ranlib"}\""
+  '';
+
   dontUseSconsCheck = true;
   dontUseSconsBuild = true;
   dontUseSconsInstall = true;
@@ -127,7 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "ENABLE_SAMPLES" false)
 
     # features
-    (cmakeBool "ENABLE_INTEL_CPU" stdenv.hostPlatform.isx86_64)
+    (cmakeBool "ENABLE_INTEL_CPU" true)
     (cmakeBool "ENABLE_INTEL_GPU" true)
     (cmakeBool "ENABLE_INTEL_NPU" stdenv.hostPlatform.isx86_64)
     (cmakeBool "ENABLE_JS" false)
