From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.clr: introduce SimpleOpenCLSamples based impureTests
Date: Sat, 25 Oct 2025 14:22:33 +0000
Message-ID: <455559.patch.db66ea8970f6@nixpkgs.nixlore.dev>
In-Reply-To: <455559@nixpkgs.nixlore.dev>
References: <455559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455559/commits/db66ea8970f6603ff86db51ff4ce9ad3dd498fd1
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need a more modern set of OpenCL tests. AMD's official OpenCL
samples have not been maintained in 7 years.
---
 .../rocm-modules/6/clr/default.nix            |   3 +
 .../simple-opencl-samples-system-deps.patch   |  24 ++++
 .../6/clr/test-simple-opencl-samples.nix      | 124 ++++++++++++++++++
 3 files changed, 151 insertions(+)
 create mode 100644 pkgs/development/rocm-modules/6/clr/simple-opencl-samples-system-deps.patch
 create mode 100644 pkgs/development/rocm-modules/6/clr/test-simple-opencl-samples.nix

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index d5f3e42f1193..ae18b316fe94 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -280,6 +280,9 @@ stdenv.mkDerivation (finalAttrs: {
       opencl-example = callPackage ./test-opencl-example.nix {
         clr = finalAttrs.finalPackage;
       };
+      simple-opencl-samples = callPackage ./test-simple-opencl-samples.nix {
+        clr = finalAttrs.finalPackage;
+      };
     };
 
     selectGpuTargets =
diff --git a/pkgs/development/rocm-modules/6/clr/simple-opencl-samples-system-deps.patch b/pkgs/development/rocm-modules/6/clr/simple-opencl-samples-system-deps.patch
new file mode 100644
index 000000000000..7051949397ac
--- /dev/null
+++ b/pkgs/development/rocm-modules/6/clr/simple-opencl-samples-system-deps.patch
@@ -0,0 +1,24 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3b73eec..304d08e 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -18,18 +18,11 @@ project(SimpleOpenCLSamples VERSION 1.0)
+ 
+ option(SAMPLES_ENABLE_EXCEPTIONS "Enable Exceptions for OpenCL Errors")
+ 
+-set(OpenCL_INCLUDE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/external/OpenCL-Headers CACHE PATH "Path to OpenCL Headers")
+-find_package(OpenCL)
++find_package(OpenCL REQUIRED)
+ 
+ include_directories(${CMAKE_CURRENT_SOURCE_DIR}/include)
+ include_directories(${OpenCL_INCLUDE_DIR})
+ 
+-add_subdirectory(external/OpenCL-Headers)
+-add_subdirectory(external/opencl-icd-loader)
+-set_target_properties(OpenCL PROPERTIES FOLDER "OpenCL-ICD-Loader")
+-set_target_properties(cllayerinfo PROPERTIES FOLDER "OpenCL-ICD-Loader")
+-set(OpenCL_LIBRARIES OpenCL)
+-
+ if(IS_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/external/opencl-extension-loader)
+     add_subdirectory(external/opencl-extension-loader)
+ else()
diff --git a/pkgs/development/rocm-modules/6/clr/test-simple-opencl-samples.nix b/pkgs/development/rocm-modules/6/clr/test-simple-opencl-samples.nix
new file mode 100644
index 000000000000..de07a07fcc09
--- /dev/null
+++ b/pkgs/development/rocm-modules/6/clr/test-simple-opencl-samples.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  stdenv,
+  makeImpureTest,
+  fetchFromGitHub,
+  clr,
+  cmake,
+  pkg-config,
+  opencl-headers,
+  ocl-icd,
+}:
+
+let
+  examples = stdenv.mkDerivation {
+    pname = "simple-opencl-samples";
+    version = "2025-09-29";
+
+    src = fetchFromGitHub {
+      owner = "bashbaug";
+      repo = "SimpleOpenCLSamples";
+      rev = "d58373658308d2f8a10c969fb5e5aa8e3b78ec15";
+      hash = "sha256-7EA8R2IJYjPg0m0StCVmEh/mbWQvJ0zLSGjbx7ql++k=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+    ];
+
+    buildInputs = [
+      opencl-headers
+      ocl-icd
+    ];
+
+    patches = [
+      ./simple-opencl-samples-system-deps.patch
+    ];
+
+    cmakeFlags = [
+      (lib.cmakeFeature "OpenCL_INCLUDE_DIR" "${lib.getInclude opencl-headers}/include")
+      (lib.cmakeFeature "OpenCL_LIBRARY" "${lib.getLib ocl-icd}/lib/libOpenCL.so")
+      (lib.cmakeBool "SAMPLES_ENABLE_EXCEPTIONS" true)
+    ];
+
+    # Samples install to $out/Release instead of CMAKE_INSTALL_BINDIR for some reason
+    postInstall = ''
+      if [ -d $out/Release ]; then
+        mkdir -p $out/bin
+        mv $out/Release/* $out/bin/
+        rmdir $out/Release
+      fi
+    '';
+
+    meta = with lib; {
+      description = "Simple, self-contained OpenCL samples";
+      homepage = "https://github.com/bashbaug/SimpleOpenCLSamples";
+      license = licenses.mit;
+      platforms = platforms.linux;
+      teams = [ teams.rocm ];
+    };
+  };
+
+in
+makeImpureTest {
+  name = "simple-opencl-samples";
+  testedPackage = "rocmPackages_6.clr";
+
+  sandboxPaths = [
+    "/sys"
+    "/dev/dri"
+    "/dev/kfd"
+  ];
+
+  nativeBuildInputs = [ examples ];
+
+  OCL_ICD_VENDORS = "${clr.icd}/etc/OpenCL/vendors";
+  testScript = ''
+    set -euo pipefail
+    export AMD_LOG_LEVEL=2
+    echo "OCL_ICD_VENDORS=$OCL_ICD_VENDORS"
+
+    cd ${examples}/bin
+
+    (set -x
+    # Basic enumeration and queries
+    ./enumopencl
+    ./enumopenclpp
+    ./extendeddevicequeries
+    ./newqueries
+    ./loaderinfo
+
+    # Buffer operations
+    ./copybuffer
+    ./copybufferkernel
+
+    # Kernel compilation tests
+    ./kernelfromfile
+    ./ndrangekernelfromfile
+
+    # Shared Virtual Memory tests
+    ./svmqueries
+    ./fgsvmhelloworld
+    ./cgsvmhelloworld
+
+    # Atomic operations
+    ./floatatomics
+
+    # Queue experiments
+    ./enumqueuefamilies
+    ./queueexperiments
+
+    # Actual compute workloads
+    ./julia
+    ./mandelbrot
+    )
+
+    echo "=== OpenCL tests completed successfully ==="
+  '';
+
+  meta = with lib; {
+    description = "Test that OpenCL works with ROCm";
+    teams = [ teams.rocm ];
+  };
+}
