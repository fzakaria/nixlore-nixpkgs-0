From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fixup! onnxruntime: Add support for openvino execution provider
Date: Sun, 02 Nov 2025 09:40:38 +0000
Message-ID: <457745.patch.a2ee2d129a54@nixpkgs.nixlore.dev>
In-Reply-To: <457745@nixpkgs.nixlore.dev>
References: <457745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457745/commits/a2ee2d129a549318f124ff4462766612217423e4
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix       |  1 +
 .../op/openvino/cmake-install-paths.patch     | 28 +++++++++----------
 pkgs/by-name/op/openvino/package.nix          |  6 ++--
 .../python-modules/openvino/default.nix       | 16 +++++------
 4 files changed, 25 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index d72d1e4d2910..c5483ff3ac6d 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -32,6 +32,7 @@
   cudaPackages ? { },
   rocmPackages,
   openvino,
+  onnxruntime,
 }@inputs:
 
 let
diff --git a/pkgs/by-name/op/openvino/cmake-install-paths.patch b/pkgs/by-name/op/openvino/cmake-install-paths.patch
index 9ea1ef48068d..7f73b572da5d 100644
--- a/pkgs/by-name/op/openvino/cmake-install-paths.patch
+++ b/pkgs/by-name/op/openvino/cmake-install-paths.patch
@@ -19,7 +19,7 @@
 -    set(OV_CPACK_PYTHONDIR python)
 +    find_package(Python QUIET REQUIRED COMPONENTS Interpreter Development)
 +    set(OV_CPACK_PYTHONDIR "${CMAKE_INSTALL_LIBDIR}/python${Python_VERSION_MAJOR}.${Python_VERSION_MINOR}/site-packages")
- 
+
      if(USE_BUILD_TYPE_SUBFOLDER)
          set(build_type ${CMAKE_BUILD_TYPE})
 @@ -49,11 +50,11 @@ macro(ov_archive_cpack_set_dirs)
@@ -36,7 +36,7 @@
 -    set(OV_CPACK_PLUGINSDIR ${OV_CPACK_RUNTIMEDIR})
 +    set(OV_CPACK_PLUGINSDIR "${OV_CPACK_RUNTIMEDIR}/openvino")
  endmacro()
- 
+
  ov_archive_cpack_set_dirs()
 @@ -78,9 +79,9 @@ macro(ov_define_component_include_rules)
      # licensing
@@ -66,22 +66,22 @@
 +++ b/src/plugins/intel_npu/tools/compile_tool/CMakeLists.txt
 @@ -28,7 +28,7 @@ ov_add_target(ADD_CPPLINT
                        npu_tools_utils)
- 
+
  set_target_properties(${TARGET_NAME} PROPERTIES
 -                          FOLDER ${CMAKE_CURRENT_SOURCE_DIR}
 +                          FOLDER ${CMAKE_CURRENT_SOURCE_DIR} OUTPUT_NAME ov-${TARGET_NAME}
                            CXX_STANDARD 17)
- 
+
  # TODO: fix warnings and remove this exception
 @@ -41,13 +41,13 @@ endif()
  #
- 
+
  install(TARGETS ${TARGET_NAME}
 -        RUNTIME DESTINATION "tools/${TARGET_NAME}"
 +        RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
          COMPONENT ${NPU_INTERNAL_COMPONENT}
          ${OV_CPACK_COMP_NPU_INTERNAL_EXCLUDE_ALL})
- 
+
  if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/README.md")
      install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/README.md"
 -            DESTINATION "tools/${TARGET_NAME}"
@@ -93,22 +93,22 @@
 +++ b/src/plugins/intel_npu/tools/protopipe/CMakeLists.txt
 @@ -52,7 +52,7 @@ ov_add_target(ADD_CPPLINT
                LINK_LIBRARIES PRIVATE ${DEPENDENCIES})
- 
+
  set_target_properties(${TARGET_NAME} PROPERTIES
 -                          FOLDER ${CMAKE_CURRENT_SOURCE_DIR}
 +                          FOLDER ${CMAKE_CURRENT_SOURCE_DIR} OUTPUT_NAME ov-${TARGET_NAME}
                            CXX_STANDARD 17)
- 
+
  #
 @@ -60,13 +60,13 @@ set_target_properties(${TARGET_NAME} PROPERTIES
  #
- 
+
  install(TARGETS ${TARGET_NAME}
 -        RUNTIME DESTINATION "tools/${TARGET_NAME}"
 +        RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
          COMPONENT ${NPU_INTERNAL_COMPONENT}
          ${OV_CPACK_COMP_NPU_INTERNAL_EXCLUDE_ALL})
- 
+
  if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/README.md")
      install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/README.md"
 -            DESTINATION "tools/${TARGET_NAME}"
@@ -120,22 +120,22 @@
 +++ b/src/plugins/intel_npu/tools/single-image-test/CMakeLists.txt
 @@ -50,7 +50,7 @@ ov_add_target(ADD_CPPLINT
  ov_set_threading_interface_for(${TARGET_NAME})
- 
+
  set_target_properties(${TARGET_NAME} PROPERTIES
 -                          FOLDER ${CMAKE_CURRENT_SOURCE_DIR}
 +                          FOLDER ${CMAKE_CURRENT_SOURCE_DIR} OUTPUT_NAME ov-${TARGET_NAME}
                            CXX_STANDARD 17)
- 
+
  # TODO: fix warnings and remove this exception
 @@ -63,13 +63,13 @@ endif()
  #
- 
+
  install(TARGETS ${TARGET_NAME}
 -        RUNTIME DESTINATION "tools/${TARGET_NAME}"
 +        RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
          COMPONENT ${NPU_INTERNAL_COMPONENT}
          ${OV_CPACK_COMP_NPU_INTERNAL_EXCLUDE_ALL})
- 
+
  if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/README.md")
      install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/README.md"
 -            DESTINATION "tools/${TARGET_NAME}"
diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 5ea288a53b67..8473bff5adcc 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -78,6 +78,8 @@ stdenv.mkDerivation rec {
       url = "https://github.com/openvinotoolkit/openvino/commit/677716c2471cadf1bf1268eca6343498a886a229.patch?full_index=1";
       hash = "sha256-iaifJBdl7+tQZq1d8SiczUaXz+AdfMrLtwzfTmSG+XA=";
     })
+    # https://aur.archlinux.org/cgit/aur.git/tree/010-openvino-change-install-paths.patch?h=openvino
+    ./cmake-install-paths.patch
   ];
 
   outputs = [
@@ -103,10 +105,6 @@ stdenv.mkDerivation rec {
     cudaPackages.cuda_nvcc
   ];
 
-  patches = [
-    # https://aur.archlinux.org/cgit/aur.git/tree/010-openvino-change-install-paths.patch?h=openvino
-    ./cmake-install-paths.patch
-  ];
 
   postPatch = ''
     mkdir -p temp/tbbbind_${tbbbind_version}
diff --git a/pkgs/development/python-modules/openvino/default.nix b/pkgs/development/python-modules/openvino/default.nix
index b691b3a3958b..b43534bfd8af 100644
--- a/pkgs/development/python-modules/openvino/default.nix
+++ b/pkgs/development/python-modules/openvino/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   openvino-native,
   numpy,
-  packaging,
+  python,
 }:
 
 buildPythonPackage {
@@ -13,21 +13,21 @@ buildPythonPackage {
 
   src = openvino-native.python;
 
-  dependencies = [
-    numpy
-    packaging
-  ];
+  propagatedBuildInputs = [ numpy ];
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out
-    cp -Rv * $out/
+    mkdir -p $out/${python.sitePackages}
+    cp -Rv * $out/${python.sitePackages}/
 
     runHook postInstall
   '';
 
-  pythonImportsCheck = [ "openvino" ];
+  pythonImportsCheck = [
+    "openvino"
+    "openvino.runtime"
+  ];
 
   meta = with lib; {
     description = "OpenVINO(TM) Runtime";
