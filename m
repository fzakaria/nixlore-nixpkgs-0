From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openvino: fix suggestions
Date: Sat, 15 Aug 2026 17:15:25 +0000
Message-ID: <553041.patch.059ac1863020@nixpkgs.nixlore.dev>
In-Reply-To: <553041@nixpkgs.nixlore.dev>
References: <553041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553041/commits/059ac186302028580b439962561f5d8806cb3d46
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/package.nix | 41 ++++++++--------------------
 1 file changed, 11 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 03d663f5b466..6a6c8790c669 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -54,26 +54,10 @@ let
     ]
   );
 
-  npuCompiler = lib.optionalAttrs npuSupport (stdenv.mkDerivation {
-    pname = "openvino-intel-npu-compiler";
-    version = "8.2.0";
-
-    src = fetchurl {
-      url = "https://storage.openvinotoolkit.org/dependencies/thirdparty/linux/npu_compiler/npu_compiler_vcl_ubuntu_24_04-8_2_0-9802763.tar.gz";
-      hash = "sha256-xfK2be5sQkzS2N1Qz5lYbSEABwMSG7/F7ZkRr1YiHkk=";
-    };
-
-    sourceRoot = ".";
-
-    installPhase = ''
-      mkdir -p $out/lib
-
-      cp build_manifest.json $out/
-      cp lib/libopenvino_intel_npu_compiler.so $out/lib/
-      cp lib/libopenvino_intel_npu_compiler_loader.so $out/lib/
-      cp lib/libnpu_interpreter_runtime.so $out/lib/
-    '';
-  });
+  npuCompiler = fetchurl {
+    url = "https://storage.openvinotoolkit.org/dependencies/thirdparty/linux/npu_compiler/npu_compiler_vcl_ubuntu_24_04-8_2_0-9802763.tar.gz";
+    hash = "sha256-xfK2be5sQkzS2N1Qz5lYbSEABwMSG7/F7ZkRr1YiHkk=";
+  };
 
   openvino = stdenv.mkDerivation (finalAttrs: {
     pname = "openvino";
@@ -122,10 +106,6 @@ let
   dontUseSconsBuild = true;
   dontUseSconsInstall = true;
 
-  preConfigure = lib.optionalString npuSupport ''
-    export NPU_PLUGIN_COMPILER_ROOT="${npuCompiler}"
-  '';
-
   cmakeFlags = [
     "-Wno-dev"
     "-DCMAKE_MODULE_PATH:PATH=${placeholder "out"}/lib/cmake"
@@ -198,18 +178,19 @@ let
 
   enableParallelBuilding = true;
 
+  appendRunpaths = lib.optionals npuSupport [
+    "${lib.getLib level-zero}/lib"
+  ];
+
   postInstall = ''
     mkdir -p $python/lib
     mv $lib/lib/python* $python/lib/
   ''
   + lib.optionalString npuSupport ''
     mkdir -p $lib/lib/openvino
-    cp ${npuCompiler}/lib/libopenvino_intel_npu_compiler*.so $lib/lib/openvino/
-    cp ${npuCompiler}/lib/libnpu_interpreter_runtime.so \
-      $lib/lib/openvino/libopenvino_intel_npu_vm_runtime.so
-
-    ln -s ${level-zero}/lib/libze_loader.so.1 \
-      $lib/lib/libze_loader.so.1
+    tar -xzf ${npuCompiler} --strip-components=0 -C $TMPDIR
+    cp $TMPDIR/lib/libopenvino_intel_npu_compiler*.so $lib/lib/openvino/
+    cp $TMPDIR/lib/libnpu_interpreter_runtime.so $lib/lib/openvino/libopenvino_intel_npu_vm_runtime.so
   '';
 
   postFixup = ''
