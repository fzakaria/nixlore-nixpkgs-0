From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libtorch-bin: migrate to by-name
Date: Fri, 12 Sep 2025 14:20:59 +0000
Message-ID: <442386.patch.8c94cc467b0f@nixpkgs.nixlore.dev>
In-Reply-To: <442386@nixpkgs.nixlore.dev>
References: <442386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442386/commits/8c94cc467b0fd30a6b676bbac329557b2706e2ab
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/li/libtorch-bin/binary-hashes.nix |  20 +++
 pkgs/by-name/li/libtorch-bin/package.nix      | 134 ++++++++++++++++++
 pkgs/by-name/li/libtorch-bin/prefetch.sh      |  38 +++++
 .../li/libtorch-bin/test/CMakeLists.txt       |   5 +
 pkgs/by-name/li/libtorch-bin/test/default.nix |  64 +++++++++
 pkgs/by-name/li/libtorch-bin/test/test.cpp    |  20 +++
 .../libraries/science/math/libtorch/bin.nix   | 134 ------------------
 .../science/math/libtorch/binary-hashes.nix   |  20 ---
 .../science/math/libtorch/prefetch.sh         |  38 -----
 .../science/math/libtorch/test/CMakeLists.txt |   5 -
 .../science/math/libtorch/test/default.nix    |  64 ---------
 .../science/math/libtorch/test/test.cpp       |  20 ---
 pkgs/top-level/all-packages.nix               |   2 -
 13 files changed, 281 insertions(+), 283 deletions(-)
 create mode 100644 pkgs/by-name/li/libtorch-bin/binary-hashes.nix
 create mode 100644 pkgs/by-name/li/libtorch-bin/package.nix
 create mode 100755 pkgs/by-name/li/libtorch-bin/prefetch.sh
 create mode 100644 pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt
 create mode 100644 pkgs/by-name/li/libtorch-bin/test/default.nix
 create mode 100644 pkgs/by-name/li/libtorch-bin/test/test.cpp
 delete mode 100644 pkgs/development/libraries/science/math/libtorch/bin.nix
 delete mode 100644 pkgs/development/libraries/science/math/libtorch/binary-hashes.nix
 delete mode 100755 pkgs/development/libraries/science/math/libtorch/prefetch.sh
 delete mode 100644 pkgs/development/libraries/science/math/libtorch/test/CMakeLists.txt
 delete mode 100644 pkgs/development/libraries/science/math/libtorch/test/default.nix
 delete mode 100644 pkgs/development/libraries/science/math/libtorch/test/test.cpp

diff --git a/pkgs/by-name/li/libtorch-bin/binary-hashes.nix b/pkgs/by-name/li/libtorch-bin/binary-hashes.nix
new file mode 100644
index 000000000000..94b37ea729a6
--- /dev/null
+++ b/pkgs/by-name/li/libtorch-bin/binary-hashes.nix
@@ -0,0 +1,20 @@
+version:
+builtins.getAttr version {
+  "2.9.0" = {
+    aarch64-darwin-cpu = {
+      name = "libtorch-macos-arm64-2.9.0.zip";
+      url = "https://download.pytorch.org/libtorch/cpu/libtorch-macos-arm64-2.9.0.zip";
+      hash = "sha256-inwzvGPPKK6KVBoMijpXVKV+V3QcmQbBhYdFlZbZ/ho=";
+    };
+    x86_64-linux-cpu = {
+      name = "libtorch-shared-with-deps-2.9.0-cpu.zip";
+      url = "https://download.pytorch.org/libtorch/cpu/libtorch-shared-with-deps-2.9.0%2Bcpu.zip";
+      hash = "sha256-GrfTahXLCOeMQD07+yEU4K6WCbmQMjv0GXc+EMS95e0=";
+    };
+    x86_64-linux-cuda = {
+      name = "libtorch-shared-with-deps-2.9.0-cu130.zip";
+      url = "https://download.pytorch.org/libtorch/cu130/libtorch-shared-with-deps-2.9.0%2Bcu130.zip";
+      hash = "sha256-u8l7JIy2rdk6nxv6UxNmFcfOVcpjvZnIEr5CczVNRDQ=";
+    };
+  };
+}
diff --git a/pkgs/by-name/li/libtorch-bin/package.nix b/pkgs/by-name/li/libtorch-bin/package.nix
new file mode 100644
index 000000000000..f0b5a08af427
--- /dev/null
+++ b/pkgs/by-name/li/libtorch-bin/package.nix
@@ -0,0 +1,134 @@
+{
+  callPackage,
+  stdenv,
+  fetchzip,
+  lib,
+  llvmPackages,
+  config,
+
+  autoAddDriverRunpath,
+  autoPatchelfHook,
+  patchelf,
+  fixDarwinDylibNames,
+
+  cudaSupport ? config.cudaSupport,
+  cudaPackages_13,
+  libz,
+}:
+
+let
+  # The binary libtorch distribution statically links the CUDA
+  # toolkit. This means that we do not need to provide CUDA to
+  # this derivation. However, we should ensure on version bumps
+  # that the CUDA toolkit for `passthru.tests` is still
+  # up-to-date.
+  version = "2.9.0";
+  device = if cudaSupport then "cuda" else "cpu";
+  srcs = import ./binary-hashes.nix version;
+  unavailable = throw "libtorch is not available for this platform";
+in
+stdenv.mkDerivation {
+  inherit version;
+  pname = "libtorch";
+
+  src = fetchzip srcs."${stdenv.hostPlatform.system}-${device}" or unavailable;
+
+  nativeBuildInputs =
+    if stdenv.hostPlatform.isDarwin then
+      [ fixDarwinDylibNames ]
+    else
+      [
+        patchelf
+        autoPatchelfHook
+      ]
+      ++ lib.optionals cudaSupport [ autoAddDriverRunpath ];
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontStrip = true;
+
+  installPhase = ''
+    # Copy headers and CMake files.
+    mkdir -p $dev
+    cp -r include $dev
+    cp -r share $dev
+
+    install -Dm755 -t $out/lib lib/*${stdenv.hostPlatform.extensions.sharedLibrary}*
+
+    # We do not care about Java support...
+    rm -f $out/lib/lib*jni* 2> /dev/null || true
+
+    # Fix up library paths for split outputs
+    substituteInPlace $dev/share/cmake/Torch/TorchConfig.cmake \
+      --replace \''${TORCH_INSTALL_PREFIX}/lib "$out/lib" \
+
+    substituteInPlace \
+      $dev/share/cmake/Caffe2/Caffe2Targets-release.cmake \
+      --replace \''${_IMPORT_PREFIX}/lib "$out/lib" \
+  '';
+
+  postFixup =
+    let
+      rpath = lib.makeLibraryPath (
+        [ stdenv.cc.cc ]
+        ++ lib.optionals cudaSupport [
+          cudaPackages_13.cuda_cudart # libcuda.so
+          cudaPackages_13.libcufft
+          cudaPackages_13.libcurand
+          cudaPackages_13.libcusolver
+          cudaPackages_13.libcusparse
+          libz
+        ]
+      );
+    in
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      find $out/lib -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
+        echo "setting rpath for $lib..."
+        patchelf --set-rpath "${rpath}:$out/lib" "$lib"
+        ${lib.optionalString cudaSupport ''
+          addDriverRunpath "$lib"
+        ''}
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      for f in $out/lib/*.dylib; do
+          otool -L $f
+      done
+      for f in $out/lib/*.dylib; do
+        if otool -L $f | grep "@rpath/libomp.dylib" >& /dev/null; then
+          install_name_tool -change "@rpath/libomp.dylib" ${llvmPackages.openmp}/lib/libomp.dylib $f
+        fi
+        install_name_tool -id $out/lib/$(basename $f) $f || true
+        for rpath in $(otool -L $f | grep rpath | awk '{print $1}');do
+          install_name_tool -change $rpath $out/lib/$(basename $rpath) $f
+        done
+      done
+      for f in $out/lib/*.dylib; do
+          otool -L $f
+      done
+    '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  passthru.tests.cmake = callPackage ./test {
+    inherit cudaSupport;
+  };
+
+  meta = {
+    description = "C++ API of the PyTorch machine learning framework";
+    homepage = "https://pytorch.org/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    # Includes CUDA and Intel MKL, but redistributions of the binary are not limited.
+    # https://docs.nvidia.com/cuda/eula/index.html
+    # https://www.intel.com/content/www/us/en/developer/articles/license/onemkl-license-faq.html
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ junjihashimoto ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/li/libtorch-bin/prefetch.sh b/pkgs/by-name/li/libtorch-bin/prefetch.sh
new file mode 100755
index 000000000000..9b64e2541396
--- /dev/null
+++ b/pkgs/by-name/li/libtorch-bin/prefetch.sh
@@ -0,0 +1,38 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-prefetch-scripts
+
+set -eou pipefail
+
+version=$1
+
+bucket="https://download.pytorch.org/libtorch"
+CUDA_VERSION=cu130
+
+url_and_key_list=(
+  "aarch64-darwin-cpu $bucket/cpu/libtorch-macos-arm64-${version}.zip libtorch-macos-arm64-${version}.zip"
+  "x86_64-linux-cpu $bucket/cpu/libtorch-shared-with-deps-${version}%2Bcpu.zip libtorch-shared-with-deps-${version}-cpu.zip"
+  "x86_64-linux-cuda $bucket/${CUDA_VERSION}/libtorch-shared-with-deps-${version}%2B${CUDA_VERSION}.zip libtorch-shared-with-deps-${version}-${CUDA_VERSION}.zip"
+)
+
+hashfile="binary-hashes-$version.nix"
+echo "  \"$version\" = {" >> $hashfile
+
+for url_and_key in "${url_and_key_list[@]}"; do
+  key=$(echo "$url_and_key" | cut -d' ' -f1)
+  url=$(echo "$url_and_key" | cut -d' ' -f2)
+  name=$(echo "$url_and_key" | cut -d' ' -f3)
+
+  echo "prefetching ${url}..."
+  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url --unpack "$url" --name "$name"))
+
+  echo "    $key = {" >> $hashfile
+  echo "      name = \"$name\";" >> $hashfile
+  echo "      url = \"$url\";" >> $hashfile
+  echo "      hash = \"$hash\";" >> $hashfile
+  echo "    };" >> $hashfile
+
+  echo
+done
+
+echo "  };" >> $hashfile
+echo "done."
diff --git a/pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt b/pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt
new file mode 100644
index 000000000000..4e96704a4c17
--- /dev/null
+++ b/pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt
@@ -0,0 +1,5 @@
+cmake_minimum_required(VERSION 3.0)
+find_package(Torch REQUIRED)
+set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${TORCH_CXX_FLAGS}")
+add_executable(test test.cpp)
+target_link_libraries(test "${TORCH_LIBRARIES}")
diff --git a/pkgs/by-name/li/libtorch-bin/test/default.nix b/pkgs/by-name/li/libtorch-bin/test/default.nix
new file mode 100644
index 000000000000..01ae0e7d2c97
--- /dev/null
+++ b/pkgs/by-name/li/libtorch-bin/test/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  libtorch-bin,
+  linkFarm,
+  symlinkJoin,
+
+  cudaSupport,
+  cudaPackages ? { },
+}:
+let
+  inherit (cudaPackages) cudatoolkit cudnn;
+
+  cudatoolkit_joined = symlinkJoin {
+    name = "${cudatoolkit.name}-unsplit";
+    paths = [
+      cudatoolkit.out
+      cudatoolkit.lib
+    ];
+  };
+
+  # We do not have access to /run/opengl-driver/lib in the sandbox,
+  # so use a stub instead.
+  cudaStub = linkFarm "cuda-stub" [
+    {
+      name = "libcuda.so.1";
+      path = "${cudatoolkit}/lib/stubs/libcuda.so";
+    }
+  ];
+
+in
+stdenv.mkDerivation {
+  pname = "libtorch-test";
+  version = libtorch-bin.version;
+
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.unions [
+      ./CMakeLists.txt
+      ./test.cpp
+    ];
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ libtorch-bin ] ++ lib.optionals cudaSupport [ cudnn ];
+
+  cmakeFlags = lib.optionals cudaSupport [ "-DCUDA_TOOLKIT_ROOT_DIR=${cudatoolkit_joined}" ];
+
+  doCheck = true;
+
+  installPhase = ''
+    touch $out
+  '';
+
+  checkPhase =
+    lib.optionalString cudaSupport ''
+      LD_LIBRARY_PATH=${cudaStub}''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH \
+    ''
+    + ''
+      ./test
+    '';
+}
diff --git a/pkgs/by-name/li/libtorch-bin/test/test.cpp b/pkgs/by-name/li/libtorch-bin/test/test.cpp
new file mode 100644
index 000000000000..ca238fba521d
--- /dev/null
+++ b/pkgs/by-name/li/libtorch-bin/test/test.cpp
@@ -0,0 +1,20 @@
+#undef NDEBUG
+#include <cassert>
+
+#include <iostream>
+
+#include <torch/torch.h>
+
+int main() {
+  torch::Tensor tensor = torch::eye(3);
+
+  float checkData[] = {
+    1, 0, 0,
+    0, 1, 0,
+    0, 0, 1
+  };
+
+  torch::Tensor check = torch::from_blob(checkData, {3, 3});
+
+  assert(tensor.allclose(check));
+}
diff --git a/pkgs/development/libraries/science/math/libtorch/bin.nix b/pkgs/development/libraries/science/math/libtorch/bin.nix
deleted file mode 100644
index f0b5a08af427..000000000000
--- a/pkgs/development/libraries/science/math/libtorch/bin.nix
+++ /dev/null
@@ -1,134 +0,0 @@
-{
-  callPackage,
-  stdenv,
-  fetchzip,
-  lib,
-  llvmPackages,
-  config,
-
-  autoAddDriverRunpath,
-  autoPatchelfHook,
-  patchelf,
-  fixDarwinDylibNames,
-
-  cudaSupport ? config.cudaSupport,
-  cudaPackages_13,
-  libz,
-}:
-
-let
-  # The binary libtorch distribution statically links the CUDA
-  # toolkit. This means that we do not need to provide CUDA to
-  # this derivation. However, we should ensure on version bumps
-  # that the CUDA toolkit for `passthru.tests` is still
-  # up-to-date.
-  version = "2.9.0";
-  device = if cudaSupport then "cuda" else "cpu";
-  srcs = import ./binary-hashes.nix version;
-  unavailable = throw "libtorch is not available for this platform";
-in
-stdenv.mkDerivation {
-  inherit version;
-  pname = "libtorch";
-
-  src = fetchzip srcs."${stdenv.hostPlatform.system}-${device}" or unavailable;
-
-  nativeBuildInputs =
-    if stdenv.hostPlatform.isDarwin then
-      [ fixDarwinDylibNames ]
-    else
-      [
-        patchelf
-        autoPatchelfHook
-      ]
-      ++ lib.optionals cudaSupport [ autoAddDriverRunpath ];
-
-  dontBuild = true;
-  dontConfigure = true;
-  dontStrip = true;
-
-  installPhase = ''
-    # Copy headers and CMake files.
-    mkdir -p $dev
-    cp -r include $dev
-    cp -r share $dev
-
-    install -Dm755 -t $out/lib lib/*${stdenv.hostPlatform.extensions.sharedLibrary}*
-
-    # We do not care about Java support...
-    rm -f $out/lib/lib*jni* 2> /dev/null || true
-
-    # Fix up library paths for split outputs
-    substituteInPlace $dev/share/cmake/Torch/TorchConfig.cmake \
-      --replace \''${TORCH_INSTALL_PREFIX}/lib "$out/lib" \
-
-    substituteInPlace \
-      $dev/share/cmake/Caffe2/Caffe2Targets-release.cmake \
-      --replace \''${_IMPORT_PREFIX}/lib "$out/lib" \
-  '';
-
-  postFixup =
-    let
-      rpath = lib.makeLibraryPath (
-        [ stdenv.cc.cc ]
-        ++ lib.optionals cudaSupport [
-          cudaPackages_13.cuda_cudart # libcuda.so
-          cudaPackages_13.libcufft
-          cudaPackages_13.libcurand
-          cudaPackages_13.libcusolver
-          cudaPackages_13.libcusparse
-          libz
-        ]
-      );
-    in
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      find $out/lib -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
-        echo "setting rpath for $lib..."
-        patchelf --set-rpath "${rpath}:$out/lib" "$lib"
-        ${lib.optionalString cudaSupport ''
-          addDriverRunpath "$lib"
-        ''}
-      done
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      for f in $out/lib/*.dylib; do
-          otool -L $f
-      done
-      for f in $out/lib/*.dylib; do
-        if otool -L $f | grep "@rpath/libomp.dylib" >& /dev/null; then
-          install_name_tool -change "@rpath/libomp.dylib" ${llvmPackages.openmp}/lib/libomp.dylib $f
-        fi
-        install_name_tool -id $out/lib/$(basename $f) $f || true
-        for rpath in $(otool -L $f | grep rpath | awk '{print $1}');do
-          install_name_tool -change $rpath $out/lib/$(basename $rpath) $f
-        done
-      done
-      for f in $out/lib/*.dylib; do
-          otool -L $f
-      done
-    '';
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  passthru.tests.cmake = callPackage ./test {
-    inherit cudaSupport;
-  };
-
-  meta = {
-    description = "C++ API of the PyTorch machine learning framework";
-    homepage = "https://pytorch.org/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    # Includes CUDA and Intel MKL, but redistributions of the binary are not limited.
-    # https://docs.nvidia.com/cuda/eula/index.html
-    # https://www.intel.com/content/www/us/en/developer/articles/license/onemkl-license-faq.html
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ junjihashimoto ];
-    platforms = [
-      "aarch64-darwin"
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix b/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix
deleted file mode 100644
index 94b37ea729a6..000000000000
--- a/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-version:
-builtins.getAttr version {
-  "2.9.0" = {
-    aarch64-darwin-cpu = {
-      name = "libtorch-macos-arm64-2.9.0.zip";
-      url = "https://download.pytorch.org/libtorch/cpu/libtorch-macos-arm64-2.9.0.zip";
-      hash = "sha256-inwzvGPPKK6KVBoMijpXVKV+V3QcmQbBhYdFlZbZ/ho=";
-    };
-    x86_64-linux-cpu = {
-      name = "libtorch-shared-with-deps-2.9.0-cpu.zip";
-      url = "https://download.pytorch.org/libtorch/cpu/libtorch-shared-with-deps-2.9.0%2Bcpu.zip";
-      hash = "sha256-GrfTahXLCOeMQD07+yEU4K6WCbmQMjv0GXc+EMS95e0=";
-    };
-    x86_64-linux-cuda = {
-      name = "libtorch-shared-with-deps-2.9.0-cu130.zip";
-      url = "https://download.pytorch.org/libtorch/cu130/libtorch-shared-with-deps-2.9.0%2Bcu130.zip";
-      hash = "sha256-u8l7JIy2rdk6nxv6UxNmFcfOVcpjvZnIEr5CczVNRDQ=";
-    };
-  };
-}
diff --git a/pkgs/development/libraries/science/math/libtorch/prefetch.sh b/pkgs/development/libraries/science/math/libtorch/prefetch.sh
deleted file mode 100755
index 9b64e2541396..000000000000
--- a/pkgs/development/libraries/science/math/libtorch/prefetch.sh
+++ /dev/null
@@ -1,38 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-prefetch-scripts
-
-set -eou pipefail
-
-version=$1
-
-bucket="https://download.pytorch.org/libtorch"
-CUDA_VERSION=cu130
-
-url_and_key_list=(
-  "aarch64-darwin-cpu $bucket/cpu/libtorch-macos-arm64-${version}.zip libtorch-macos-arm64-${version}.zip"
-  "x86_64-linux-cpu $bucket/cpu/libtorch-shared-with-deps-${version}%2Bcpu.zip libtorch-shared-with-deps-${version}-cpu.zip"
-  "x86_64-linux-cuda $bucket/${CUDA_VERSION}/libtorch-shared-with-deps-${version}%2B${CUDA_VERSION}.zip libtorch-shared-with-deps-${version}-${CUDA_VERSION}.zip"
-)
-
-hashfile="binary-hashes-$version.nix"
-echo "  \"$version\" = {" >> $hashfile
-
-for url_and_key in "${url_and_key_list[@]}"; do
-  key=$(echo "$url_and_key" | cut -d' ' -f1)
-  url=$(echo "$url_and_key" | cut -d' ' -f2)
-  name=$(echo "$url_and_key" | cut -d' ' -f3)
-
-  echo "prefetching ${url}..."
-  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url --unpack "$url" --name "$name"))
-
-  echo "    $key = {" >> $hashfile
-  echo "      name = \"$name\";" >> $hashfile
-  echo "      url = \"$url\";" >> $hashfile
-  echo "      hash = \"$hash\";" >> $hashfile
-  echo "    };" >> $hashfile
-
-  echo
-done
-
-echo "  };" >> $hashfile
-echo "done."
diff --git a/pkgs/development/libraries/science/math/libtorch/test/CMakeLists.txt b/pkgs/development/libraries/science/math/libtorch/test/CMakeLists.txt
deleted file mode 100644
index 4e96704a4c17..000000000000
--- a/pkgs/development/libraries/science/math/libtorch/test/CMakeLists.txt
+++ /dev/null
@@ -1,5 +0,0 @@
-cmake_minimum_required(VERSION 3.0)
-find_package(Torch REQUIRED)
-set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${TORCH_CXX_FLAGS}")
-add_executable(test test.cpp)
-target_link_libraries(test "${TORCH_LIBRARIES}")
diff --git a/pkgs/development/libraries/science/math/libtorch/test/default.nix b/pkgs/development/libraries/science/math/libtorch/test/default.nix
deleted file mode 100644
index 01ae0e7d2c97..000000000000
--- a/pkgs/development/libraries/science/math/libtorch/test/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  libtorch-bin,
-  linkFarm,
-  symlinkJoin,
-
-  cudaSupport,
-  cudaPackages ? { },
-}:
-let
-  inherit (cudaPackages) cudatoolkit cudnn;
-
-  cudatoolkit_joined = symlinkJoin {
-    name = "${cudatoolkit.name}-unsplit";
-    paths = [
-      cudatoolkit.out
-      cudatoolkit.lib
-    ];
-  };
-
-  # We do not have access to /run/opengl-driver/lib in the sandbox,
-  # so use a stub instead.
-  cudaStub = linkFarm "cuda-stub" [
-    {
-      name = "libcuda.so.1";
-      path = "${cudatoolkit}/lib/stubs/libcuda.so";
-    }
-  ];
-
-in
-stdenv.mkDerivation {
-  pname = "libtorch-test";
-  version = libtorch-bin.version;
-
-  src = lib.fileset.toSource {
-    root = ./.;
-    fileset = lib.fileset.unions [
-      ./CMakeLists.txt
-      ./test.cpp
-    ];
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ libtorch-bin ] ++ lib.optionals cudaSupport [ cudnn ];
-
-  cmakeFlags = lib.optionals cudaSupport [ "-DCUDA_TOOLKIT_ROOT_DIR=${cudatoolkit_joined}" ];
-
-  doCheck = true;
-
-  installPhase = ''
-    touch $out
-  '';
-
-  checkPhase =
-    lib.optionalString cudaSupport ''
-      LD_LIBRARY_PATH=${cudaStub}''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH \
-    ''
-    + ''
-      ./test
-    '';
-}
diff --git a/pkgs/development/libraries/science/math/libtorch/test/test.cpp b/pkgs/development/libraries/science/math/libtorch/test/test.cpp
deleted file mode 100644
index ca238fba521d..000000000000
--- a/pkgs/development/libraries/science/math/libtorch/test/test.cpp
+++ /dev/null
@@ -1,20 +0,0 @@
-#undef NDEBUG
-#include <cassert>
-
-#include <iostream>
-
-#include <torch/torch.h>
-
-int main() {
-  torch::Tensor tensor = torch::eye(3);
-
-  float checkData[] = {
-    1, 0, 0,
-    0, 1, 0,
-    0, 0, 1
-  };
-
-  torch::Tensor check = torch::from_blob(checkData, {3, 3});
-
-  assert(tensor.allclose(check));
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c710b9473bd4..6463249e8eb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1582,8 +1582,6 @@ with pkgs;
 
   libtensorflow = python3.pkgs.tensorflow-build.libtensorflow;
 
-  libtorch-bin = callPackage ../development/libraries/science/math/libtorch/bin.nix { };
-
   behave = with python3Packages; toPythonApplication behave;
 
   blockdiag = with python3Packages; toPythonApplication blockdiag;
