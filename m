From: "u" <xyiii@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bgfx: init at 1.164.9539-586
Date: Fri, 09 Oct 2026 02:28:26 +0000
Message-ID: <571957.patch.bef030a232a7@nixpkgs.nixlore.dev>
In-Reply-To: <571957@nixpkgs.nixlore.dev>
References: <571957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571957/commits/bef030a232a75ad67bd3325241d72aad9b0a699f
X-GitHub-Login: uuxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/bg/bgfx/cmake-version.patch      |  19 +++
 pkgs/by-name/bg/bgfx/glslang-public-api.patch |  34 ++++
 pkgs/by-name/bg/bgfx/package.nix              | 151 ++++++++++++++++++
 pkgs/by-name/bg/bgfx/system-avif.patch        |  47 ++++++
 pkgs/by-name/bg/bgfx/system-dxc.patch         |  27 ++++
 .../bg/bgfx/system-shader-libraries.cmake     |  35 ++++
 .../bg/bgfx/system-shader-libraries.patch     |  38 +++++
 pkgs/by-name/bg/bgfx/test.nix                 |  43 +++++
 pkgs/by-name/bg/bgfx/test/CMakeLists.txt      |   6 +
 pkgs/by-name/bg/bgfx/test/main.cpp            |  16 ++
 10 files changed, 416 insertions(+)
 create mode 100644 pkgs/by-name/bg/bgfx/cmake-version.patch
 create mode 100644 pkgs/by-name/bg/bgfx/glslang-public-api.patch
 create mode 100644 pkgs/by-name/bg/bgfx/package.nix
 create mode 100644 pkgs/by-name/bg/bgfx/system-avif.patch
 create mode 100644 pkgs/by-name/bg/bgfx/system-dxc.patch
 create mode 100644 pkgs/by-name/bg/bgfx/system-shader-libraries.cmake
 create mode 100644 pkgs/by-name/bg/bgfx/system-shader-libraries.patch
 create mode 100644 pkgs/by-name/bg/bgfx/test.nix
 create mode 100644 pkgs/by-name/bg/bgfx/test/CMakeLists.txt
 create mode 100644 pkgs/by-name/bg/bgfx/test/main.cpp

diff --git a/pkgs/by-name/bg/bgfx/cmake-version.patch b/pkgs/by-name/bg/bgfx/cmake-version.patch
new file mode 100644
index 000000000000..5fa9e50431b7
--- /dev/null
+++ b/pkgs/by-name/bg/bgfx/cmake-version.patch
@@ -0,0 +1,19 @@
+Allow source archive builds to supply the bgfx commit count.
+Without Git history, the installed CMake package version ends in an empty
+component (e.g. 1.164.), breaking versioned find_package requests.
+Keep automatic Git-derived values uncached so reconfiguration sees updates.
+Upstream status: not submitted upstream.
+
+--- a/cmake/version.cmake
++++ b/cmake/version.cmake
+@@ -30,7 +30,9 @@
+ file(READ "${BGFX_DIR}/scripts/bgfx.idl" BGFX_IDL)
+ string(REGEX MATCH "version\\(([^\)]+)\\)" BGFX_API_VERSION ${BGFX_IDL})
+ set(BGFX_API_VERSION ${CMAKE_MATCH_1})
+-set(BGFX_REV_NUMBER ${GIT_REV_COUNT})
++if(NOT DEFINED BGFX_REV_NUMBER)
++	set(BGFX_REV_NUMBER ${GIT_REV_COUNT})
++endif()
+ set(BGFX_REV ${GIT_REV})
+ 
+ # set project specific versions
diff --git a/pkgs/by-name/bg/bgfx/glslang-public-api.patch b/pkgs/by-name/bg/bgfx/glslang-public-api.patch
new file mode 100644
index 000000000000..1be399b4ed59
--- /dev/null
+++ b/pkgs/by-name/bg/bgfx/glslang-public-api.patch
@@ -0,0 +1,34 @@
+Use the installed public glslang API for WGSL uniform block reflection.
+The internal type headers are not installed by the packaged glslang.
+shaderc collects numeric uniforms into UniformBlock. The public
+getUniformBlockIndex API maps a uniform to its containing block, whose size
+can then be queried without depending on the internal TType definition.
+Upstream status: not submitted upstream.
+
+--- a/bgfx/tools/shaderc/shaderc_wgsl.cpp
++++ b/bgfx/tools/shaderc/shaderc_wgsl.cpp
+@@ -22,8 +22,6 @@
+ #include <spirv_reflect.hpp>
+ 
+ #define ENABLE_OPT 1
+-#include <BaseTypes.h>
+-#include <Types.h>
+ #include <ShaderLang.h>
+ #include <ResourceLimits.h>
+ #include <SPIRV/GlslangToSpv.h>
+@@ -662,12 +660,10 @@
+ 				uint32_t blockIndex = 0;
+ 				for (uint32_t ii = 0, num = program->getNumUniformVariables(); ii < num; ++ii)
+ 				{
+-					const glslang::TType* type = program->getUniformBlockTType(ii);
+-					if (NULL != type
+-					&&  glslang::EbtBlock   == type->getBasicType()
+-					&&  glslang::EvqUniform == type->getQualifier().storage)
++					const int index = program->getUniformBlockIndex(ii);
++					if (index >= 0)
+ 					{
+-						blockIndex = ii;
++						blockIndex = uint32_t(index);
+ 						break;
+ 					}
+ 				}
diff --git a/pkgs/by-name/bg/bgfx/package.nix b/pkgs/by-name/bg/bgfx/package.nix
new file mode 100644
index 000000000000..329bc7b8ddd0
--- /dev/null
+++ b/pkgs/by-name/bg/bgfx/package.nix
@@ -0,0 +1,151 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  libGL,
+  libx11,
+  libxcb,
+  wayland,
+  vulkan-loader,
+  directx-shader-compiler,
+  glslang,
+  spirv-tools,
+  spirv-cross,
+  meshoptimizer,
+  libavif,
+  callPackage,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "bgfx";
+  # bgfx.cmake tags combine the bgfx version and the CMake packaging revision.
+  version = "1.164.9539-586";
+
+  # Upstream's CMake project pins a compatible set of bgfx, bx and bimg.
+  src = fetchFromGitHub {
+    owner = "bkaradzic";
+    repo = "bgfx.cmake";
+    # v1.164.9539-586; keep the immutable commit as the fetch reference.
+    rev = "a0649dcc72ca1dc9fb7ac58e257ae2340be3d070";
+    fetchSubmodules = true;
+    hash = "sha256-I9HJxnJJapDshch+M80/kQfmWKKpJazSvFrrrHnqqE8=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "bin"
+  ];
+  strictDeps = true;
+
+  # GCC's implicit FMA contraction breaks bx scalar/SIMD bitwise parity on ARM.
+  # Keep explicit FMA operations while preventing contraction of ordinary ones.
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-ffp-contract=off";
+
+  patches = [
+    ./cmake-version.patch
+    ./glslang-public-api.patch
+    ./system-shader-libraries.patch
+    ./system-avif.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ ./system-dxc.patch ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      libxcb
+      wayland
+    ]
+    ++ [
+      glslang
+      spirv-tools
+      spirv-cross
+      meshoptimizer
+      libavif
+    ];
+
+  # The exported CMake target links consumers against these libraries.
+  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    libx11
+  ];
+
+  # These backends load their libraries at runtime rather than linking them.
+  postPatch =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace bgfx/src/renderer_vk.cpp \
+        --replace-fail '"libvulkan.so.1"' '"${lib.getLib vulkan-loader}/lib/libvulkan.so.1"'
+      substituteInPlace bgfx/src/glcontext_egl.cpp \
+        --replace-fail '"libEGL.so.1"' '"${lib.getLib libGL}/lib/libEGL.so.1"' \
+        --replace-fail '"libGL.so.1"' '"${lib.getLib libGL}/lib/libGL.so.1"' \
+        --replace-fail '"libGLESv2.so.2"' '"${lib.getLib libGL}/lib/libGLESv2.so.2"' \
+        --replace-fail '"libwayland-egl.so.1"' '"${lib.getLib wayland}/lib/libwayland-egl.so.1"'
+
+      substituteInPlace bgfx/tools/shaderc/shaderc_dxil.cpp \
+        --replace-fail '"libdxcompiler.so"' '"${lib.getLib directx-shader-compiler}/lib/libdxcompiler.so"'
+    ''
+    + ''
+      # shaderc uses the bundled Tint C++ API; replacing it needs a compatible
+      # Dawn/Tint library package. The shader libraries below can be external.
+      cp ${./system-shader-libraries.cmake} cmake/bgfx/system-shader-libraries.cmake
+    '';
+
+  cmakeFlags = [
+    # Source archives lack the Git history used to generate bgfxConfigVersion.cmake.
+    (lib.cmakeFeature "BGFX_REV_NUMBER" (lib.versions.patch finalAttrs.version))
+    (lib.cmakeFeature "BGFX_LIBRARY_TYPE" "SHARED")
+    (lib.cmakeBool "CMAKE_POSITION_INDEPENDENT_CODE" true)
+    (lib.cmakeBool "BGFX_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "BGFX_BUILD_TOOLS" true)
+    (lib.cmakeBool "BGFX_BUILD_TESTS" false)
+    # Avoid collisions with other tools, such as Adobe's bin2c.
+    (lib.cmakeFeature "BGFX_TOOLS_PREFIX" "bgfx-")
+    (lib.cmakeFeature "MESHOPTIMIZER_LIBRARIES" "${lib.getLib meshoptimizer}/lib/libmeshoptimizer${stdenv.hostPlatform.extensions.sharedLibrary}")
+    (lib.cmakeFeature "MESHOPTIMIZER_INCLUDE_DIR" "${lib.getDev meshoptimizer}/include")
+    (lib.cmakeBool "BGFX_CUSTOM_TARGETS" false)
+  ];
+
+  # Keep notices for the statically linked bx, bimg and bundled third-party code.
+  postInstall = ''
+    (
+      cd "$src"
+      install -Dm644 LICENSE $out/share/licenses/bgfx/bgfx.cmake/LICENSE
+      find bgfx bx bimg -type f \( \
+        -iname 'license*' -o -iname 'copying*' -o -iname 'notice*' -o -iname 'unlicense*' \
+      \) -exec install -Dm644 {} $out/share/licenses/bgfx/{} \;
+    )
+  '';
+
+  # Check that an installed CMake consumer can link and run the Noop renderer.
+  passthru.tests.consumer = callPackage ./test.nix {
+    bgfx = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Cross-platform rendering library with multiple graphics backends";
+    homepage = "https://github.com/bkaradzic/bgfx";
+    license = with lib.licenses; [
+      bsd2
+      bsd3
+      asl20
+      mit
+      isc # l-smash, linked into texturev
+      zlib # lodepng and nanosvg, embedded in bimg_decode
+      cc0
+    ];
+    maintainers = [ lib.maintainers.uuxyz ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "bgfx-shaderc";
+    outputsToInstall = [
+      "out"
+      "bin"
+    ];
+  };
+})
diff --git a/pkgs/by-name/bg/bgfx/system-avif.patch b/pkgs/by-name/bg/bgfx/system-avif.patch
new file mode 100644
index 000000000000..58e4408b351f
--- /dev/null
+++ b/pkgs/by-name/bg/bgfx/system-avif.patch
@@ -0,0 +1,47 @@
+Use the installed libavif, which provides its own decoder dependencies.
+Do not compile the bundled libavif/dav1d amalgamations or add their private
+headers: image_decode.cpp already uses the public avif/avif.h interface.
+Upstream status: packaging-specific; not submitted upstream.
+
+--- a/cmake/bimg/bimg_decode.cmake
++++ b/cmake/bimg/bimg_decode.cmake
+@@ -21,14 +21,6 @@
+ 	${BIMG_DIR}/src/image_decode*.* #
+ 	#
+ 	${LOADPNG_SOURCES} #
+-)
+-
+-# AVIF decoding (libavif + dav1d), enabled by default in bimg
+-set(BIMG_DECODE_AVIF_SOURCES
+-	${BIMG_DIR}/3rdparty/dav1d/dav1d-amalgamated.c #
+-	${BIMG_DIR}/3rdparty/dav1d/dav1d-bitdepth-8.c #
+-	${BIMG_DIR}/3rdparty/dav1d/dav1d-bitdepth-16.c #
+-	${BIMG_DIR}/3rdparty/libavif/libavif-amalgamated.c #
+ )
+ 
+ add_library(bimg_decode STATIC ${BIMG_DECODE_SOURCES})
+@@ -72,22 +64,8 @@
+ endif()
+ 
+ if(BIMG_DECODE_AVIF)
+-	target_sources(bimg_decode PRIVATE ${BIMG_DECODE_AVIF_SOURCES})
+-
+-	# dav1d amalgamated sources require C11
+-	set_target_properties(bimg_decode PROPERTIES C_STANDARD 11 C_STANDARD_REQUIRED YES)
+-
+-	target_compile_definitions(bimg_decode PRIVATE AVIF_CODEC_DAV1D)
+-
+-	target_include_directories(
+-		bimg_decode
+-		PRIVATE ${BIMG_DIR}/3rdparty/libavif #
+-				${BIMG_DIR}/3rdparty/libavif/include #
+-				${BIMG_DIR}/3rdparty/libavif/third_party/libyuv/include #
+-				${BIMG_DIR}/3rdparty/dav1d #
+-				${BIMG_DIR}/3rdparty/dav1d/include #
+-				$<$<C_COMPILER_ID:MSVC>:${BIMG_DIR}/3rdparty/dav1d/include/compat/msvc> #
+-	)
++	find_package(libavif CONFIG REQUIRED)
++	target_link_libraries(bimg_decode PRIVATE avif)
+ endif()
+ 
+ if(BGFX_INSTALL AND NOT BGFX_LIBRARY_TYPE MATCHES "SHARED")
diff --git a/pkgs/by-name/bg/bgfx/system-dxc.patch b/pkgs/by-name/bg/bgfx/system-dxc.patch
new file mode 100644
index 000000000000..cd0bb719be8b
--- /dev/null
+++ b/pkgs/by-name/bg/bgfx/system-dxc.patch
@@ -0,0 +1,27 @@
+Use the packaged DXC on Linux without installing the bundled binary.
+Load the configured library name directly so an absolute Nix store path is
+not prefixed with the shaderc executable directory.
+Upstream status: packaging-specific; not submitted upstream.
+
+--- a/cmake/bgfx/shaderc.cmake
++++ b/cmake/bgfx/shaderc.cmake
+@@ -49,7 +49,7 @@
+ 				${BGFX_DIR}/3rdparty/directx-headers/include
+ 				${BGFX_DIR}/3rdparty/directx-headers/include/wsl/stubs
+ 	)
+-	set(DXCOMPILER_RUNTIME ${BGFX_DIR}/tools/bin/linux/libdxcompiler.so)
++	set(DXCOMPILER_RUNTIME)
+ elseif(WIN32)
+ 	set(DXCOMPILER_RUNTIME ${BGFX_DIR}/tools/bin/windows/dxcompiler.dll)
+ endif()
+--- a/bgfx/tools/shaderc/shaderc_dxil.cpp
++++ b/bgfx/tools/shaderc/shaderc_dxil.cpp
+@@ -227,7 +227,7 @@
+ 		dxcCompilerDll.join(dxcCompilerDllName);
+ 
+ 		Dxc dxc;
+-		dxc.dll = bx::dlopen(dxcCompilerDll.getCPtr() );
++		dxc.dll = bx::dlopen(dxcCompilerDllName);
+ 
+ 		if (NULL == dxc.dll)
+ 		{
diff --git a/pkgs/by-name/bg/bgfx/system-shader-libraries.cmake b/pkgs/by-name/bg/bgfx/system-shader-libraries.cmake
new file mode 100644
index 000000000000..742cc27ec1bd
--- /dev/null
+++ b/pkgs/by-name/bg/bgfx/system-shader-libraries.cmake
@@ -0,0 +1,35 @@
+# Preserve the target names expected by shaderc while using installed libraries.
+find_package(glslang CONFIG REQUIRED)
+add_library(glslang INTERFACE)
+target_link_libraries(glslang INTERFACE
+    glslang::glslang
+    glslang::SPIRV
+    glslang::glslang-default-resource-limits
+)
+get_target_property(glslang_includes glslang::glslang INTERFACE_INCLUDE_DIRECTORIES)
+foreach(include_dir IN LISTS glslang_includes)
+    target_include_directories(glslang INTERFACE
+        "${include_dir}/glslang"
+        "${include_dir}/glslang/Public"
+        "${include_dir}/glslang/Include"
+    )
+endforeach()
+
+find_package(SPIRV-Tools-opt CONFIG REQUIRED)
+add_library(spirv-opt INTERFACE)
+target_link_libraries(spirv-opt INTERFACE SPIRV-Tools-opt)
+
+# Load glsl before cpp: the exported cpp target references spirv-cross-glsl.
+foreach(component core glsl hlsl msl cpp reflect util)
+    find_package(spirv_cross_${component} CONFIG REQUIRED)
+endforeach()
+add_library(spirv-cross INTERFACE)
+target_link_libraries(spirv-cross INTERFACE
+    spirv-cross-core
+    spirv-cross-cpp
+    spirv-cross-glsl
+    spirv-cross-hlsl
+    spirv-cross-msl
+    spirv-cross-reflect
+    spirv-cross-util
+)
diff --git a/pkgs/by-name/bg/bgfx/system-shader-libraries.patch b/pkgs/by-name/bg/bgfx/system-shader-libraries.patch
new file mode 100644
index 000000000000..731b1d48626a
--- /dev/null
+++ b/pkgs/by-name/bg/bgfx/system-shader-libraries.patch
@@ -0,0 +1,38 @@
+Use the shader libraries supplied by the packaging environment.
+Upstream status: packaging-specific; not submitted upstream.
+
+--- a/cmake/bgfx/CMakeLists.txt
++++ b/cmake/bgfx/CMakeLists.txt
+@@ -21,9 +21,7 @@
+ 	include(geometryv.cmake)
+ endif()
+ if(BGFX_BUILD_TOOLS_SHADER)
+-	include(3rdparty/spirv-opt.cmake)
+-	include(3rdparty/spirv-cross.cmake)
+-	include(3rdparty/glslang.cmake)
++	include(system-shader-libraries.cmake)
+ 	include(3rdparty/webgpu.cmake)
+ 	include(3rdparty/tint.cmake)
+ 	include(shaderc.cmake)
+--- a/bgfx/tools/geometryc/geometryc.cpp
++++ b/bgfx/tools/geometryc/geometryc.cpp
+@@ -14,7 +14,7 @@
+ #include <tinystl/vector.h>
+ namespace stl = tinystl;
+ 
+-#include <meshoptimizer/src/meshoptimizer.h>
++#include <meshoptimizer.h>
+ 
+ #define CGLTF_VALIDATE_ENABLE_ASSERTS BX_CONFIG_DEBUG
+ #define CGLTF_IMPLEMENTATION
+--- a/cmake/bgfx/geometryc.cmake
++++ b/cmake/bgfx/geometryc.cmake
+@@ -19,7 +19,7 @@
+ )
+ add_executable(geometryc ${GEOMETRYC_SOURCES})
+ 
+-target_include_directories(geometryc PRIVATE ${MESHOPTIMIZER_INCLUDE_DIR})
++target_include_directories(geometryc PRIVATE ${MESHOPTIMIZER_INCLUDE_DIR} ${BGFX_DIR}/3rdparty)
+ target_link_libraries(geometryc PRIVATE bx bgfx-vertexlayout ${MESHOPTIMIZER_LIBRARIES})
+ target_compile_definitions(geometryc PRIVATE "-D_CRT_SECURE_NO_WARNINGS")
+ set_target_properties(
diff --git a/pkgs/by-name/bg/bgfx/test.nix b/pkgs/by-name/bg/bgfx/test.nix
new file mode 100644
index 000000000000..cd5474dd0417
--- /dev/null
+++ b/pkgs/by-name/bg/bgfx/test.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  bgfx,
+}:
+
+stdenv.mkDerivation {
+  pname = "bgfx-consumer-test";
+  inherit (bgfx) version;
+  src = lib.fileset.toSource {
+    root = ./test;
+    fileset = lib.fileset.unions [
+      ./test/CMakeLists.txt
+      ./test/main.cpp
+    ];
+  };
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+  buildInputs = [ bgfx ];
+  cmakeFlags = [
+    (lib.cmakeFeature "EXPECTED_BGFX_VERSION" (lib.head (lib.splitString "-" bgfx.version)))
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 consumer $out/bin/bgfx-consumer-test
+    runHook postInstall
+  '';
+
+  # No display server or GPU is needed by the Noop renderer.
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/bgfx-consumer-test
+    runHook postInstallCheck
+  '';
+}
diff --git a/pkgs/by-name/bg/bgfx/test/CMakeLists.txt b/pkgs/by-name/bg/bgfx/test/CMakeLists.txt
new file mode 100644
index 000000000000..369d2df2d842
--- /dev/null
+++ b/pkgs/by-name/bg/bgfx/test/CMakeLists.txt
@@ -0,0 +1,6 @@
+cmake_minimum_required(VERSION 3.21)
+project(bgfx-consumer LANGUAGES CXX)
+
+find_package(bgfx ${EXPECTED_BGFX_VERSION} EXACT CONFIG REQUIRED)
+add_executable(consumer main.cpp)
+target_link_libraries(consumer PRIVATE bgfx::bgfx)
diff --git a/pkgs/by-name/bg/bgfx/test/main.cpp b/pkgs/by-name/bg/bgfx/test/main.cpp
new file mode 100644
index 000000000000..29049b116af9
--- /dev/null
+++ b/pkgs/by-name/bg/bgfx/test/main.cpp
@@ -0,0 +1,16 @@
+#include <bgfx/bgfx.h>
+
+int main()
+{
+    bgfx::Init init;
+    init.type = bgfx::RendererType::Noop;
+    init.swapChain.width = 1;
+    init.swapChain.height = 1;
+    if (!bgfx::init(init)) {
+        return 1;
+    }
+    bgfx::touch(0);
+    bgfx::frame();
+    bgfx::shutdown();
+    return 0;
+}
