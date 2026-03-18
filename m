From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openimagedenoise: fix cuda cmake patch
Date: Wed, 18 Mar 2026 19:31:53 +0000
Message-ID: <501114.patch.31c1182bfd8d@nixpkgs.nixlore.dev>
In-Reply-To: <501114@nixpkgs.nixlore.dev>
References: <501114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501114/commits/31c1182bfd8d716abf2d50627dc615aae5f5ece6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openimagedenoise/cuda.patch | 32 +++++++++++----------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/op/openimagedenoise/cuda.patch b/pkgs/by-name/op/openimagedenoise/cuda.patch
index 4bc5172d8830..d1b59d9f186b 100644
--- a/pkgs/by-name/op/openimagedenoise/cuda.patch
+++ b/pkgs/by-name/op/openimagedenoise/cuda.patch
@@ -1,21 +1,16 @@
-Remove upstream workarounds for CMake "limitations" that do not appear to exist
-in nixpkgs build environment, but rather break the build, presumably because
-CMAKE_INSTALL_{BIN,LIB}DIR is an absolute path in our build so
-CMAKE_INSTALL_PREFIX has no effect.
-
 diff --git a/devices/CMakeLists.txt b/devices/CMakeLists.txt
-index d5111cd..43986ad 100644
+index a0ea112..4d03b4f 100644
 --- a/devices/CMakeLists.txt
 +++ b/devices/CMakeLists.txt
-@@ -53,7 +53,6 @@ if(OIDN_DEVICE_CUDA)
-       -DCMAKE_CXX_COMPILER:FILEPATH=${_host_compiler}
-       -DCMAKE_TOOLCHAIN_FILE:FILEPATH=${CMAKE_TOOLCHAIN_FILE}
-       -DCMAKE_BUILD_TYPE:STRING=${CMAKE_BUILD_TYPE}
--      -DCMAKE_INSTALL_PREFIX:PATH=${CMAKE_CURRENT_BINARY_DIR}/cuda/preinstall
-       -DCMAKE_INSTALL_BINDIR:PATH=${CMAKE_INSTALL_BINDIR}
-       -DCMAKE_INSTALL_LIBDIR:PATH=${CMAKE_INSTALL_LIBDIR}
-       -DCUDAToolkit_ROOT:PATH=${CUDAToolkit_ROOT}
-@@ -69,14 +68,6 @@ if(OIDN_DEVICE_CUDA)
+@@ -47,7 +47,6 @@ if(OIDN_DEVICE_CUDA)
+     -DCMAKE_CXX_COMPILER:FILEPATH=${_host_compiler}
+     -DCMAKE_TOOLCHAIN_FILE:FILEPATH=${CMAKE_TOOLCHAIN_FILE}
+     -DCMAKE_BUILD_TYPE:STRING=${CMAKE_BUILD_TYPE}
+-    -DCMAKE_INSTALL_PREFIX:PATH=${CMAKE_CURRENT_BINARY_DIR}/cuda/preinstall
+     -DCMAKE_INSTALL_BINDIR:PATH=${CMAKE_INSTALL_BINDIR}
+     -DCMAKE_INSTALL_LIBDIR:PATH=${CMAKE_INSTALL_LIBDIR}
+     -DOIDN_ROOT_BINARY_DIR:PATH=${OIDN_ROOT_BINARY_DIR}
+@@ -78,14 +77,6 @@ if(OIDN_DEVICE_CUDA)
      DEPENDS
        OpenImageDenoise_core
    )
@@ -30,3 +25,10 @@ index d5111cd..43986ad 100644
  endif()
  
  if(OIDN_DEVICE_HIP)
+@@ -186,4 +177,4 @@ endif()
+ 
+ if(OIDN_DEVICE_METAL)
+   add_subdirectory(metal)
+-endif()
+\ No newline at end of file
++endif()
