From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/67] rocmPackages_10.hipfile: init at 10.1
Date: Tue, 27 Oct 2026 04:27:08 +0000
Message-ID: <579526.patch.66d5267e15fd@nixpkgs.nixlore.dev>
In-Reply-To: <579526@nixpkgs.nixlore.dev>
References: <579526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579526/commits/66d5267e15fd46013d57a179c613a4b7979bb0bb
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hipFile is ROCm's direct-to-GPU file I/O library, the counterpart of
cuFile. TheRock 10.1 builds it from rocm-systems projects/hipfile
(storage-libs/CMakeLists.txt). torch 2.14 needs it: Caffe2's LoadHIP
runs find_package(hipfile REQUIRED) for ROCm 7.14 and later.

- ROCM_PATH and ROCM_VERSION are passed explicitly; without them the
  build reads /opt/rocm/core-10.1/.info/version.
- backend/memcpy-kernel.hip is device code, so the library is built for
  the scope's GPU targets and carries the arch suffix.
- The unwrapped clang++ ignores NIX_CFLAGS_COMPILE and hipFile links
  libmount with a bare find_library, so util-linux's include directory
  is added through CXXFLAGS.
- Tests and examples are off; the ais-check and ais-stats tools are
  installed.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  2 +
 .../rocm-modules/10/hipfile/default.nix       | 72 +++++++++++++++++++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/rocm-modules/10/hipfile/default.nix

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 7e44b01c40d2..c72d06e9a16e 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -96,6 +96,8 @@ let
       };
       rocprofiler-sdk = self.callPackage ./rocprofiler-sdk { };
 
+      hipfile = self.callPackage ./hipfile { };
+
       rocprof-compute-viewer = self.callPackage ../rocprof-compute-viewer { };
 
       rocprof-trace-decoder = self.callPackage ./rocprof-trace-decoder { };
diff --git a/pkgs/development/rocm-modules/10/hipfile/default.nix b/pkgs/development/rocm-modules/10/hipfile/default.nix
new file mode 100644
index 000000000000..86b3353af136
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/hipfile/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  cmake,
+  rocm-cmake,
+  clr,
+  rocm-runtime,
+  rocprofiler-register,
+  util-linux,
+  gpuTargets ? (clr.localGpuTargets or clr.gpuTargets),
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hipfile${clr.gpuArchSuffix}";
+  version = "10.1";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-systems";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [ "projects/hipfile" ];
+    hash = "sha256-huhoP2J2qw/y6xdhlcLF3kH7CO2cjL5FEJXAmVucANY=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/hipfile";
+
+  # The unwrapped clang++ ignores NIX_CFLAGS_COMPILE, and hipFile links
+  # libmount with a bare find_library and no include directory.
+  env.CXXFLAGS = "-isystem ${lib.getDev util-linux}/include";
+
+  nativeBuildInputs = [
+    cmake
+    rocm-cmake
+    clr
+  ];
+
+  buildInputs = [
+    clr
+    rocm-runtime
+    rocprofiler-register
+    # libmount, for mount-point detection
+    util-linux
+  ];
+
+  cmakeFlags = [
+    # Without ROCM_PATH, the build reads /opt/rocm/core-10.1/.info/version.
+    (lib.cmakeFeature "ROCM_PATH" "${clr}")
+    (lib.cmakeFeature "ROCM_VERSION" "10.1.0")
+    (lib.cmakeFeature "CMAKE_HIP_COMPILER" "amdclang++")
+    (lib.cmakeFeature "CMAKE_HIP_COMPILER_ROCM_ROOT" "${clr}")
+    # backend/memcpy-kernel.hip is device code.
+    (lib.cmakeFeature "CMAKE_HIP_ARCHITECTURES" (lib.concatStringsSep ";" gpuTargets))
+    (lib.cmakeBool "BUILD_TESTING" false)
+    (lib.cmakeBool "AIS_INSTALL_EXAMPLES" false)
+    # Manually define CMAKE_INSTALL_<DIR>
+    # See: https://github.com/NixOS/nixpkgs/pull/197838
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+  ];
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "Direct-to-GPU file I/O for ROCm, the counterpart of cuFile";
+    homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/hipfile";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
