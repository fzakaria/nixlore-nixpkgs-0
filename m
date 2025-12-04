From: "MelihDarcanxyz" <MelihDarcanxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: opensubdiv-3.6.1
Date: Thu, 04 Dec 2025 16:06:00 +0000
Message-ID: <467862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467862
X-GitHub-Login: MelihDarcanxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

I'm trying to update my `25.05` to `25.11`, following packages do not build due to `opensubdiv`:
- blender-5.0.0
- python3.13-openusd-25.05.01
- f3d-3.3.0

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314874998

### Relevant log output

```console
Sourcing setup-cuda-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/939gmbni9gl0axanfh8lq98v3wy82zwz-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/43x56amy82gc829wpak69a8xx9bqvzi9-cmake-config.patch
patching file opensubdiv-config.cmake.in
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing setupCUDAToolkitCompilers
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ayysgq64b5yvj2na2g5nvrqdib3ckps1-opensubdiv-3.6.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ayysgq64b5yvj2na2g5nvrqdib3ckps1-opensubdiv-3.6.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ayysgq64b5yvj2na2g5nvrqdib3ckps1-opensubdiv-3.6.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ayysgq64b5yvj2na2g5nvrqdib3ckps1-opensubdiv-3.6.1/share/doc/OpenSubdiv -DCMAKE_INSTALL_INFODIR=/nix/store/ayysgq64b5yvj2na2g5nvrqdib3ckps1-opensubdiv-3.6.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ayysgq64b5yvj2na2g5nvrqdib3ckps1-opensubdiv-3.6.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/njph5wd7bq060zpac0qhrcpc5k1wra8i-opensubdiv-3.6.1-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ayysgq64b5yvj2na2g5nvrqdib3ckps1-opensubdiv-3.6.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ayysgq64b5yvj2na2g5nvrqdib3ckps1-opensubdiv-3.6.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ayysgq64b5yvj2na2g5nvrqdib3ckps1-opensubdiv-3.6.1/lib -DCMAKE_STRIP=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ayysgq64b5yvj2na2g5nvrqdib3ckps1-opensubdiv-3.6.1 -DNO_CUDA:BOOL=FALSE -DNO_DX:BOOL=FALSE -DNO_EXAMPLES:BOOL=TRUE -DNO_METAL:BOOL=TRUE -DNO_OPENCL:BOOL=TRUE -DNO_REGRESSION:BOOL=TRUE -DNO_TUTORIALS:BOOL=TRUE -DGLEW_INCLUDE_DIR:STRING=/nix/store/9ib7lr3qa2hmr6zwv4ngljsgslcdhy38-glew-2.2.0-dev/include -DGLEW_LIBRARY:STRING=/nix/store/9ib7lr3qa2hmr6zwv4ngljsgslcdhy38-glew-2.2.0-dev/lib -DCUDA_HOST_COMPILER=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/c++ -DCMAKE_CUDA_HOST_COMPILER=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/c++ -DOSD_CUDA_NVCC_FLAGS=-gencode=arch=compute_75\,code=sm_75\ -gencode=arch=compute_80\,code=sm_80\ -gencode=arch=compute_86\,code=sm_86\ -gencode=arch=compute_89\,code=sm_89\ -gencode=arch=compute_90\,code=sm_90\ -gencode=arch=compute_100\,code=sm_100\ -gencode=arch=compute_120\,code=sm_120\ -gencode=arch=compute_120\,code=compute_120 -DCUDAToolkit_INCLUDE_DIR=/nix/store/v5fxg37cs48wahhyl40l540nf1l0xak7-cuda12.8-cuda_cccl-12.8.90/include\;/nix/store/5bw5y5qs8d8jlxifp1rjrykmaq435hhy-cuda12.8-cuda_cudart-12.8.90/include\;/nix/store/01y6fiyrvd7xjp9bdszqgwwbwj7plb83-cuda12.8-cuda_nvcc-12.8.93/include -DCUDAToolkit_ROOT=/nix/store/v5fxg37cs48wahhyl40l540nf1l0xak7-cuda12.8-cuda_cccl-12.8.90\;/nix/store/5bw5y5qs8d8jlxifp1rjrykmaq435hhy-cuda12.8-cuda_cudart-12.8.90\;/nix/store/01y6fiyrvd7xjp9bdszqgwwbwj7plb83-cuda12.8-cuda_nvcc-12.8.93
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Compiling OpenSubdiv version v3_6_1
-- Using cmake version 4.1.2
-- Found OpenMP_C: -fopenmp (found version "4.5")
-- Found OpenMP_CXX: -fopenmp (found version "4.5")
-- Found OpenMP: TRUE (found version "4.5")
[33mCMake Warning at CMakeLists.txt:369 (find_package):
  By not providing "FindTBB.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "TBB", but
  CMake did not find one.

  Could not find a package configuration file provided by "TBB" (requested
  version 2018) with any of the following names:

    TBBConfig.cmake
    tbb-config.cmake

  Add the installation prefix of "TBB" to CMAKE_PREFIX_PATH or set "TBB_DIR"
  to a directory containing one of the above files.  If "TBB" provides a
  separate development package or SDK, be sure it has been installed.

[0m
-- Found OpenGL: /nix/store/mm4v6w3wj8wi5qc6rwdrb2rkqs08whp9-libglvnd-1.7.0/lib/libOpenGL.so
[33mCMake Warning (dev) at CMakeLists.txt:386 (find_package):
  Policy CMP0146 is not set: The FindCUDA module is removed.  Run "cmake
  --help-policy CMP0146" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found CUDA: /nix/store/01y6fiyrvd7xjp9bdszqgwwbwj7plb83-cuda12.8-cuda_nvcc-12.8.93 (found suitable version "12.8", minimum required is "4.0")
-- Found X11: /nix/store/l7mab2s2kjsz2pz8dfgvh39af7w7gji1-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/ja09m2gfni7pqk4bsrhjb8y9cq74rspp-libx11-1.8.12/lib/libX11.so;/nix/store/55071y2xjibw8f317scvlg788w31k7k8-libxext-1.3.6/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/ja09m2gfni7pqk4bsrhjb8y9cq74rspp-libx11-1.8.12/lib/libX11.so;/nix/store/55071y2xjibw8f317scvlg788w31k7k8-libxext-1.3.6/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Could NOT find GLFW (missing: GLFW_INCLUDE_DIR GLFW_LIBRARIES) (Required is at least version "3.0.0")
-- Could NOT find PTex (missing: PTEX_INCLUDE_DIR PTEX_LIBRARY) (Required is at least version "2.0")
-- Could NOT find ZLIB (missing: ZLIB_LIBRARY ZLIB_INCLUDE_DIR) (Required is at least version "1.2")
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE) (Required is at least version "1.8.4")
-- Could NOT find Docutils (missing: RST2HTML_EXECUTABLE DOCUTILS_VERSION) (Required is at least version "0.9")
-- Found Python: /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 (found version "3.13.9") found components: Interpreter
[33mCMake Warning at CMakeLists.txt:460 (message):
  TBB was not found : support for TBB parallel compute kernels will be
  disabled in Osd.  If your environment supports TBB, please make sure that
  TBB's CMake config is available in the find_package() search path.

[0m
[33mCMake Warning at CMakeLists.txt:644 (message):
  Ptex was not found : the OpenSubdiv Ptex example will not be available.  If
  you do have Ptex installed and see this message, please add your Ptex path
  to FindPTex.cmake in /build/source/cmake or set it through the
  PTEX_LOCATION cmake command line argument or environment variable.

[0m
[33mCMake Warning at documentation/CMakeLists.txt:52 (message):
  Doxyen was not found : support for Doxygen automated API documentation is
  disabled.

[0m
-- Configuring done (14.4s)
-- Generating done (0.3s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CUDAToolkit_INCLUDE_DIR
    CUDAToolkit_ROOT
    GLEW_LIBRARY

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash
[  1%] [1m[34mGenerating glslPatchBSpline.gen.h[0m
[  2%] [1m[34mGenerating glslPatchBoxSplineTriangle.gen.h[0m
[  3%] [1m[34mGenerating glslPatchCommon.gen.h[0m
[  4%] [1m[34mGenerating glslPatchCommonTess.gen.h[0m
[  5%] [1m[34mGenerating patchBasisTypes.gen.h[0m
[  6%] [1m[34mGenerating glslPatchGregory.gen.h[0m
[  8%] [1m[34mGenerating glslComputeKernel.gen.h[0m
[  9%] [32mBuilding CXX object glLoader/CMakeFiles/glLoader_obj.dir/glLoader.cpp.o[0m
[ 10%] [32mBuilding CXX object opensubdiv/sdc/CMakeFiles/sdc_obj.dir/crease.cpp.o[0m
[ 11%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/bilinearPatchBuilder.cpp.o[0m
[ 12%] [32mBuilding CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/fvarLevel.cpp.o[0m
[ 13%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/faceSurface.cpp.o[0m
[ 13%] Built target doc
[ 14%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_cpu_obj.dir/cpuEvaluator.cpp.o[0m
[ 16%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/catmarkPatchBuilder.cpp.o[0m
[ 17%] [32mBuilding CXX object regression/common/CMakeFiles/regression_common_obj.dir/arg_utils.cpp.o[0m
[ 18%] [32mBuilding CXX object regression/common/CMakeFiles/regression_far_utils_obj.dir/far_utils.cpp.o[0m
[ 19%] [1m[34mGenerating glslPatchGregoryBasis.gen.h[0m
[ 20%] [32mBuilding CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/fvarRefinement.cpp.o[0m
[ 21%] [32mBuilding CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/level.cpp.o[0m
[ 22%] [1m[34mGenerating glslPatchGregoryTriangle.gen.h[0m
[ 24%] [32mBuilding CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/quadRefinement.cpp.o[0m
[ 25%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_cpu_obj.dir/cpuKernel.cpp.o[0m
[ 26%] [32mBuilding CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/refinement.cpp.o[0m
[ 27%] [32mBuilding CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/sparseSelector.cpp.o[0m
[ 28%] [1m[34mGenerating glslPatchLegacy.gen.h[0m
[ 29%] [1m[34mGenerating glslXFBKernel.gen.h[0m
[ 31%] [32mBuilding CXX object opensubdiv/sdc/CMakeFiles/sdc_obj.dir/typeTraits.cpp.o[0m
[ 32%] [32mBuilding CXX object glLoader/CMakeFiles/glLoader_obj.dir/glApi.cpp.o[0m
[ 33%] [1m[34mGenerating patchBasis.gen.h[0m
[ 34%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_gpu_obj.dir/glslPatchShaderSource.cpp.o[0m
[ 35%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_cpu_obj.dir/cpuPatchTable.cpp.o[0m
[ 35%] Built target sdc_obj
[ 36%] [32mBuilding CXX object regression/common/CMakeFiles/regression_common_obj.dir/shape_utils.cpp.o[0m
[ 37%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/error.cpp.o[0m
[ 39%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/faceTopology.cpp.o[0m
[ 40%] [32mBuilding CXX object opensubdiv/vtr/CMakeFiles/vtr_obj.dir/triRefinement.cpp.o[0m
[ 41%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_gpu_obj.dir/cpuGLVertexBuffer.cpp.o[0m
[ 42%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/faceVertex.cpp.o[0m
[ 43%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_cpu_obj.dir/cpuVertexBuffer.cpp.o[0m
[ 44%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_cpu_obj.dir/ompEvaluator.cpp.o[0m
[ 45%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/loopPatchBuilder.cpp.o[0m
[ 48%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_cpu_obj.dir/ompKernel.cpp.o[0m
[ 48%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/hash.cpp.o[0m
[ 49%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/irregularPatchBuilder.cpp.o[0m
[ 50%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_gpu_obj.dir/glLegacyGregoryPatchTable.cpp.o[0m
[ 51%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/patchBasis.cpp.o[0m
[ 52%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_gpu_obj.dir/glPatchTable.cpp.o[0m
[ 54%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/parameterization.cpp.o[0m
[ 55%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/patchDescriptor.cpp.o[0m
[ 56%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/patchBuilder.cpp.o[0m
[ 57%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/patchMap.cpp.o[0m
[ 58%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/patchTable.cpp.o[0m
[ 59%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/patchTableFactory.cpp.o[0m
[01m[K/build/source/opensubdiv/far/patchBuilder.cpp:[m[K In member function '[01m[Kint OpenSubdiv::v3_6_1::Far::PatchBuilder::[01;32m[KgatherIrregularSourcePoints[m[K(int, OpenSubdiv::v3_6_1::Far::Index, const OpenSubdiv::v3_6_1::Vtr::internal::Level::VSpan*, OpenSubdiv::v3_6_1::Far::SourcePatch&, OpenSubdiv::v3_6_1::Far::Index*, int) const[m[K':
[01m[K/build/source/opensubdiv/far/patchBuilder.cpp:1192:13:[m[K [01;35m[Kwarning: [m[Kvariable '[01m[KsourceRingSize[m[K' set but not used [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable-Wunused-but-set-variable]8;;[m[K]
 1192 |         int [01;35m[KsourceRingSize[m[K = 0;
      |             [01;35m[K^~~~~~~~~~~~~~[m[K
[ 59%] Built target vtr_obj
[ 60%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/patchTree.cpp.o[0m
[ 62%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/patchTreeBuilder.cpp.o[0m
[ 63%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_gpu_obj.dir/glVertexBuffer.cpp.o[0m
[ 63%] Built target regression_far_utils_obj
[ 64%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/ptexIndices.cpp.o[0m
[ 65%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/stencilTable.cpp.o[0m
[ 66%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/refinerSurfaceFactory.cpp.o[0m
[ 67%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_gpu_obj.dir/glXFBEvaluator.cpp.o[0m
[ 68%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/regularPatchBuilder.cpp.o[0m
[ 70%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_gpu_obj.dir/glComputeEvaluator.cpp.o[0m
[ 71%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/stencilTableFactory.cpp.o[0m
[ 72%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/surface.cpp.o[0m
[ 73%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/surfaceData.cpp.o[0m
[ 74%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/surfaceFactory.cpp.o[0m
[ 75%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/surfaceFactoryCache.cpp.o[0m
[ 77%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/stencilBuilder.cpp.o[0m
[ 78%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/tessellation.cpp.o[0m
[ 79%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_gpu_obj.dir/cudaEvaluator.cpp.o[0m
[ 79%] Built target regression_common_obj
[ 80%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_gpu_obj.dir/cudaPatchTable.cpp.o[0m
[ 81%] [32mBuilding CXX object opensubdiv/bfr/CMakeFiles/bfr_obj.dir/vertexDescriptor.cpp.o[0m
[ 82%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/topologyDescriptor.cpp.o[0m
[ 83%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_gpu_obj.dir/cudaVertexBuffer.cpp.o[0m
[ 85%] [32mBuilding CXX object opensubdiv/osd/CMakeFiles/osd_gpu_obj.dir/cudaGLVertexBuffer.cpp.o[0m
[ 86%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/topologyRefiner.cpp.o[0m
[ 87%] [32mBuilding CXX object opensubdiv/far/CMakeFiles/far_obj.dir/topologyRefinerFactory.cpp.o[0m
[ 87%] Built target osd_cpu_obj
[ 87%] Built target osd_gpu_obj
[ 87%] Built target far_obj
[ 87%] Built target bfr_obj
[ 88%] [32mBuilding CXX object opensubdiv/CMakeFiles/osd_static_cpu.dir/version.cpp.o[0m
[ 89%] [32mBuilding CXX object opensubdiv/CMakeFiles/osd_dynamic_cpu.dir/version.cpp.o[0m
[ 90%] [1m[32mLinking CXX static library ../lib/libosdCPU.a[0m
[ 91%] [1m[32mLinking CXX shared library ../lib/libosdCPU.so[0m
[ 91%] Built target osd_static_cpu
[ 91%] Built target osd_dynamic_cpu
[ 91%] Built target glLoader_obj
[ 93%] [1m[34mBuilding NVCC (Device) object opensubdiv/CMakeFiles/osd_static_gpu.dir/osd/osd_static_gpu_generated_cudaKernel.cu.o[0m
[ 94%] [1m[34mBuilding NVCC (Device) object opensubdiv/CMakeFiles/osd_dynamic_gpu.dir/osd/osd_dynamic_gpu_generated_cudaKernel.cu.o[0m
[ 95%] [1m[34mBuilding NVCC (Device) object opensubdiv/CMakeFiles/osd_static_gpu.dir/osd/osd_static_gpu_generated_cudaKernel.cu.o[0m
[31mCMake Error at /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindCUDA/make2cmake.cmake:48 (file):
  file failed to open for reading (No such file or directory):

    /build/source/build/opensubdiv/CMakeFiles/osd_static_gpu.dir/osd/osd_static_gpu_generated_cudaKernel.cu.o.NVCC-depend

[0m
[31mCMake Error at osd_static_gpu_generated_cudaKernel.cu.o.Release.cmake:234 (message):
  Error generating
  /build/source/build/opensubdiv/CMakeFiles/osd_static_gpu.dir/osd/./osd_static_gpu_generated_cudaKernel.cu.o

[0m
make[2]: *** [opensubdiv/CMakeFiles/osd_dynamic_gpu.dir/build.make:77: opensubdiv/CMakeFiles/osd_static_gpu.dir/osd/osd_static_gpu_generated_cudaKernel.cu.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 96%] [32mBuilding CXX object opensubdiv/CMakeFiles/osd_static_gpu.dir/version.cpp.o[0m
[ 97%] [1m[32mLinking CXX static library ../lib/libosdGPU.a[0m
[ 97%] Built target osd_static_gpu
make[1]: *** [CMakeFiles/Makefile2:517: opensubdiv/CMakeFiles/osd_dynamic_gpu.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```

### Additional context

```nix
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    nvidiaSettings = true;

    open = true;
  };

  nixpkgs.config.cudaSupport = true;
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.20251110.c244830`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/y49qqnpqd04nkkanxrq1x637qa61ckpg-source`

### Notify maintainers

`This package has no maintainers. If you find it useful, please consider becoming a maintainer!`

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467862
