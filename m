From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scopehal-apps: 0.1.1 -> 0.2.2
Date: Fri, 14 Aug 2026 05:57:31 +0000
Message-ID: <552528.patch.0c3cdada45db@nixpkgs.nixlore.dev>
In-Reply-To: <552528@nixpkgs.nixlore.dev>
References: <552528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552528/commits/0c3cdada45db0e971c58ba263521f97dd340fdc7
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scopehal-apps/package.nix     | 38 +++++++-----------
 .../remove-brew-molten-vk-lookup.patch        | 36 -----------------
 .../remove-macos-bundle-fixup.patch           | 39 +++++++++++++++++++
 .../remove-required-lsb-release.patch         |  5 ++-
 4 files changed, 57 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/sc/scopehal-apps/remove-brew-molten-vk-lookup.patch
 create mode 100644 pkgs/by-name/sc/scopehal-apps/remove-macos-bundle-fixup.patch

diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
index 988f32c71f08..f0d13037e83e 100644
--- a/pkgs/by-name/sc/scopehal-apps/package.nix
+++ b/pkgs/by-name/sc/scopehal-apps/package.nix
@@ -4,43 +4,41 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  gtkmm3,
-  cairomm,
+  gtk3,
   yaml-cpp,
   glfw,
+  libpng,
   libtirpc,
   liblxi,
   libsigcxx,
-  glew,
-  zstd,
+  zlib,
   wrapGAppsHook3,
   makeBinaryWrapper,
   writeDarwinBundle,
   shaderc,
   vulkan-headers,
   vulkan-loader,
-  vulkan-tools,
   glslang,
   spirv-tools,
-  ffts,
   moltenvk,
   llvmPackages,
   hidapi,
+  wayland,
+  wayland-scanner,
 }:
 
 let
-  pname = "scopehal-apps";
-  version = "0.1.1";
+  version = "0.2.2";
 in
 stdenv.mkDerivation {
   pname = "scopehal-apps";
-  version = "${version}";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "ngscopeclient";
     repo = "scopehal-apps";
     tag = "v${version}";
-    hash = "sha256-7ZXfxfRa+1fbMj2IDF/boNL/qCy4i9IyMnzIgOZunDw=";
+    hash = "sha256-LhkhSuoj6lHz3zB4U37qDkMxfV1UktIjwJvwbVGKDDM=";
     fetchSubmodules = true;
   };
 
@@ -54,6 +52,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     wrapGAppsHook3
+    wayland-scanner
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     makeBinaryWrapper
@@ -61,23 +60,21 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    cairomm
-    glew
     glfw
     glslang
+    hidapi
     liblxi
+    libpng
     libsigcxx
     vulkan-headers
     vulkan-loader
-    vulkan-tools
     yaml-cpp
-    zstd
-    hidapi
+    zlib
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    ffts
-    gtkmm3
+    gtk3
     libtirpc
+    wayland
   ]
   ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -89,16 +86,11 @@ stdenv.mkDerivation {
     "-DNGSCOPECLIENT_PACKAGE_VERSION_LONG=v${version}-0"
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    # error: variable 'empty_string' is uninitialized when passed as a const pointer argument here [-Werror,-Wuninitialized-const-pointer]
-    "-Wno-error=uninitialized"
-  ];
-
   patches = [
     ./remove-required-lsb-release.patch
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    ./remove-brew-molten-vk-lookup.patch
+    ./remove-macos-bundle-fixup.patch
   ];
 
   postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/by-name/sc/scopehal-apps/remove-brew-molten-vk-lookup.patch b/pkgs/by-name/sc/scopehal-apps/remove-brew-molten-vk-lookup.patch
deleted file mode 100644
index 015ebe8ed294..000000000000
--- a/pkgs/by-name/sc/scopehal-apps/remove-brew-molten-vk-lookup.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/src/ngscopeclient/CMakeLists.txt b/src/ngscopeclient/CMakeLists.txt
-index fb6d19fa..25611981 100644
---- a/src/ngscopeclient/CMakeLists.txt
-+++ b/src/ngscopeclient/CMakeLists.txt
-@@ -249,31 +249,6 @@ if(LINUX)
- 		DESTINATION share/mime/packages)
- endif()
- 
--if(APPLE)
--	set(APPS "\${CMAKE_INSTALL_PREFIX}/bin/ngscopeclient")
--	set(DIRS "\${CMAKE_INSTALL_PREFIX}/lib")
--	set(FRAMEWORKS "\${CMAKE_INSTALL_PREFIX}/Frameworks")
--	execute_process(
--		COMMAND brew --prefix molten-vk
--		RESULT_VARIABLE MOLTEN_VK_RESULT
--		OUTPUT_VARIABLE MOLTEN_VK_OUTPUT
--		ERROR_QUIET
--		OUTPUT_STRIP_TRAILING_WHITESPACE
--	)
--	if(NOT MOLTEN_VK_RESULT EQUAL 0)
--		message(FATAL_ERROR "failed to find Homebrew prefix for molten-vk")
--	endif()
--	# https://vulkan.lunarg.com/doc/view/1.3.275.0/mac/getting_started.html#application-bundle-structure-on-macos
--	install(FILES "${CMAKE_SOURCE_DIR}/src/ngscopeclient/macos/MoltenVK_icd.json"
--		DESTINATION bin/vulkan/icd.d/)
--	install(FILES "${MOLTEN_VK_OUTPUT}/lib/libMoltenVK.dylib" DESTINATION lib)
--	install(CODE "
--		include(BundleUtilities)
--		fixup_bundle(\"${APPS}\" \"lib/libMoltenVK.dylib\" \"${DIRS}\")
--		include(\"${CMAKE_SOURCE_DIR}/src/ngscopeclient/macos/signing.cmake\")
--		")
--endif()
--
- # ngscopeclient Windows portable zip/MSI installer build
- if(WIXPATH AND WIN32)
- 	# Run the command to get /mingw64/bin full path using where gcc
diff --git a/pkgs/by-name/sc/scopehal-apps/remove-macos-bundle-fixup.patch b/pkgs/by-name/sc/scopehal-apps/remove-macos-bundle-fixup.patch
new file mode 100644
index 000000000000..6ec07c6abc81
--- /dev/null
+++ b/pkgs/by-name/sc/scopehal-apps/remove-macos-bundle-fixup.patch
@@ -0,0 +1,39 @@
+MoltenVK comes from nixpkgs rather than Homebrew, so the `brew --prefix`
+lookup is a hard build failure here. fixup_bundle() copies dependencies into
+the output and rewrites their install names, which fails in the Nix store
+layout, and signing.cmake resolves its bundle root to
+${CMAKE_INSTALL_PREFIX}/../.. -- i.e. /nix -- and would chmod and re-sign every
+dylib it finds there.
+
+diff --git a/src/ngscopeclient/CMakeLists.txt b/src/ngscopeclient/CMakeLists.txt
+--- a/src/ngscopeclient/CMakeLists.txt
++++ b/src/ngscopeclient/CMakeLists.txt
+@@ -278,28 +278,9 @@ if(LINUX)
+ endif()
+
+ if(APPLE)
+-	set(APPS "\${CMAKE_INSTALL_PREFIX}/bin/ngscopeclient")
+-	set(DIRS "\${CMAKE_INSTALL_PREFIX}/lib")
+-	set(FRAMEWORKS "\${CMAKE_INSTALL_PREFIX}/Frameworks")
+-	execute_process(
+-		COMMAND brew --prefix molten-vk
+-		RESULT_VARIABLE MOLTEN_VK_RESULT
+-		OUTPUT_VARIABLE MOLTEN_VK_OUTPUT
+-		ERROR_QUIET
+-		OUTPUT_STRIP_TRAILING_WHITESPACE
+-	)
+-	if(NOT MOLTEN_VK_RESULT EQUAL 0)
+-		message(FATAL_ERROR "failed to find Homebrew prefix for molten-vk")
+-	endif()
+ 	# https://vulkan.lunarg.com/doc/view/1.3.275.0/mac/getting_started.html#application-bundle-structure-on-macos
+ 	install(FILES "${CMAKE_SOURCE_DIR}/src/ngscopeclient/macos/MoltenVK_icd.json"
+ 		DESTINATION bin/vulkan/icd.d/)
+-	install(FILES "${MOLTEN_VK_OUTPUT}/lib/libMoltenVK.dylib" DESTINATION lib)
+-	install(CODE "
+-		include(BundleUtilities)
+-		fixup_bundle(\"${APPS}\" \"${DIRS}/libMoltenVK.dylib\" \"${DIRS}\")
+-		include(\"${CMAKE_SOURCE_DIR}/src/ngscopeclient/macos/signing.cmake\")
+-		")
+ endif()
+
+ # ngscopeclient Windows portable zip/MSI installer build
diff --git a/pkgs/by-name/sc/scopehal-apps/remove-required-lsb-release.patch b/pkgs/by-name/sc/scopehal-apps/remove-required-lsb-release.patch
index 5a53aa4649b7..e5cb3942abf3 100644
--- a/pkgs/by-name/sc/scopehal-apps/remove-required-lsb-release.patch
+++ b/pkgs/by-name/sc/scopehal-apps/remove-required-lsb-release.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 69d8c7b..a2f3b8c 100644
+index 45deed0..a2f3b8c 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -337,14 +337,14 @@ set(CPACK_STRIP_FILES TRUE)
+@@ -353,15 +353,15 @@ set(CPACK_STRIP_FILES TRUE)
 
  # Figure out what distro version we're on
  if(LINUX)
@@ -20,3 +20,4 @@ index 69d8c7b..a2f3b8c 100644
 +		)
 
  	message(STATUS "Linux distribution target for packaging: name ${DISTRO_NAME}, version ${DISTRO_VER}")
+
