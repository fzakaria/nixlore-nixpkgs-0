From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] maplibre-native: init at 0-unstable-2026-07-13
Date: Mon, 23 Nov 2026 21:25:59 +0000
Message-ID: <592270.patch.d27007c61788@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/d27007c617880181987395f5191f6d543d2b2603
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the core library of MapLibre Native (`mbgl-core`). The build is
configured like upstream's `linux-vulkan` preset that it uses for its
releases, but without windowing.

We are packaging this older version for the sake of Martin, another
MapLibre project that we already package. Once this is merged, I
will adjust our Martin so it uses this rather than a pre-built binary.

As described in the code comments, upstream as of this version did a
number of things in the build system making this package unsuitable for
downstream distribution. They are amenable to fixing this --- I am
sending PRs and they are getting merged --- but those PRs are not fit
for backporting.

As such, the version I am packaging here has some temp vendored patches
as a stopgap, but the next time this is updated all that will go away.
Martin and this will be upgraded at the same time.

Finally, note I am setting `meta.teams` here to the Geospatial Team,
since they maintain Martin, but I am making myself a maintainer since I am
coordinating with upstream, and I don't want to dump a new package in
someone else's lap unilaterally.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ma/maplibre-native/package.nix   | 170 +++++++++++++
 ...e-installed-dependencies-and-install.patch | 227 ++++++++++++++++++
 2 files changed, 397 insertions(+)
 create mode 100644 pkgs/by-name/ma/maplibre-native/package.nix
 create mode 100644 pkgs/by-name/ma/maplibre-native/use-installed-dependencies-and-install.patch

diff --git a/pkgs/by-name/ma/maplibre-native/package.nix b/pkgs/by-name/ma/maplibre-native/package.nix
new file mode 100644
index 000000000000..09decf35c9d8
--- /dev/null
+++ b/pkgs/by-name/ma/maplibre-native/package.nix
@@ -0,0 +1,170 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+  cmake,
+  ninja,
+  pkg-config,
+  boost,
+  curl,
+  expected-lite,
+  freetype,
+  glslang,
+  harfbuzz,
+  icu,
+  libjpeg,
+  libpng,
+  libuv,
+  libwebp,
+  nunicode,
+  protozero,
+  rapidjson,
+  spirv-tools,
+  sqlite,
+  unordered_dense,
+  vulkan-headers,
+  vulkan-memory-allocator,
+  zlib,
+}:
+
+stdenv.mkDerivation {
+  pname = "maplibre-native";
+  version = "0-unstable-2026-07-13";
+
+  # This commit is the one that the maplibre_native Rust crate is written
+  # against (its build.rs's MLN_COMMIT). It is unfortunate that this is not
+  # one of upstream's `core-*` tags, but since this is being added for the
+  # sake of Martin (which we already have in Nixpkgs), I think we should just
+  # live with this semi-arbitrary choice of commit for now.
+  #
+  # When Martin 2 is released, we will be able to swap out this commit for
+  # one of the `core-*` tags after all.
+  #
+  # The `core-*` tags are the closest thing to a `maplibre-native` release (for
+  # non-mobile), so that is indeed what we should end up using.
+  src = fetchFromGitHub {
+    owner = "maplibre";
+    repo = "maplibre-native";
+    rev = "f442c704b806d6f1e64242aa462a31c6f128cf47";
+    fetchSubmodules = true;
+    hash = "sha256-zhPfuH7zsem2XQ0ZQjUEu5vxmCvTnGUR9x5Uxhd6zao=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  # Making maplibre-native easier to package is being upstreamed, against a
+  # newer maplibre-native. Some of the PRs are in fact already merged:
+  #
+  # - https://github.com/maplibre/maplibre-native/pull/5073
+  # - https://github.com/maplibre/maplibre-native/pull/5076
+  # - https://github.com/maplibre/maplibre-native/pull/5077
+  # - https://github.com/maplibre/maplibre-native/pull/5079
+  #
+  # These are still open:
+  #
+  # - https://github.com/maplibre/maplibre-native/pull/5078
+  # - https://github.com/maplibre/maplibre-native/pull/5071
+  #
+  # We are on track to have all PRs merged soon, so that when we update
+  # this package, all this will go away.
+  patches = [
+    (fetchpatch2 {
+      name = "define-vendored-glslang-in-own-file.patch";
+      url = "https://github.com/maplibre/maplibre-native/commit/7825af56fa3106632debf5f799f62ee50d68de9b.patch?full_index=1";
+      hash = "sha256-JCA6Kcvh+55JbFhthHDcq32y1lke96eW4piXB9ut1HE=";
+    })
+    # Upstream preferred a mix of improvements and cleanups, touching more lines
+    # of code, which means, except for the above, nothing actually applies
+    # cleanly to this version.
+    #
+    # As such we have instead condensed what we need into this patch. See its
+    # commit message for further details.
+    ./use-installed-dependencies-and-install.patch
+  ];
+
+  # The installed libraries are used instead, so make sure nothing still uses
+  # these.
+  postPatch = ''
+    rm -r vendor/{boost,expected-lite,freetype,glslang,harfbuzz,nunicode,protozero,rapidjson,sqlite,unordered_dense,Vulkan-Headers,VulkanMemoryAllocator}
+    rm vendor/{glslang,unordered_dense,vulkan}.cmake
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  # Header-only, and only included by the core's own sources, not its installed
+  # headers, so whatever links the core does not need it.
+  buildInputs = [ protozero ];
+
+  # `mbgl-core` is a static library, so whatever links it also needs to
+  # link these. Cf. `pkgsStatic` making all build inputs propagated.
+  propagatedBuildInputs = [
+    boost
+    curl
+    expected-lite
+    freetype
+    glslang
+    harfbuzz
+    icu
+    libjpeg
+    libpng
+    libuv
+    libwebp
+    nunicode
+    rapidjson
+    spirv-tools
+    sqlite
+    unordered_dense
+    vulkan-headers
+    vulkan-memory-allocator
+    zlib
+  ];
+
+  # The core library only, rendering with Vulkan, without any windowing. This
+  # is like upstream's `linux-vulkan` preset that it builds for its releases,
+  # except that the preset enables X11.
+  cmakeFlags = [
+    (lib.cmakeBool "MLN_WITH_VULKAN" true)
+    (lib.cmakeBool "MLN_WITH_X11" false)
+    (lib.cmakeBool "MLN_WITH_WAYLAND" false)
+    (lib.cmakeBool "MLN_WITH_GLFW" false)
+    (lib.cmakeBool "MLN_WITH_CLANG_TIDY" false)
+    (lib.cmakeBool "MLN_WITH_WERROR" false)
+  ];
+
+  # Build just the core, without the tools and tests. TODO delete once a
+  # version with `MLN_WITH_TOOLS`
+  # (https://github.com/maplibre/maplibre-native/pull/5073) and
+  # `MLN_WITH_TESTS` (https://github.com/maplibre/maplibre-native/pull/5078)
+  # can be used, by switching those off instead.
+  #
+  # Those PRs do not apply to this earlier version, and this work-around is
+  # less code to include than vendored backports of those PRs would be.
+  ninjaFlags = [ "mbgl-core" ];
+
+  # TODO delete too, as described above.
+  installPhase = ''
+    runHook preInstall
+    cmake --install . --component core
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Core library for rendering maps from MapLibre styles";
+    homepage = "https://maplibre.org/projects/native/";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ ericson2314 ];
+    teams = [ lib.teams.geospatial ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/ma/maplibre-native/use-installed-dependencies-and-install.patch b/pkgs/by-name/ma/maplibre-native/use-installed-dependencies-and-install.patch
new file mode 100644
index 000000000000..8a1e3b2bea16
--- /dev/null
+++ b/pkgs/by-name/ma/maplibre-native/use-installed-dependencies-and-install.patch
@@ -0,0 +1,227 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: John Ericson <John.Ericson@Obsidian.Systems>
+Date: Fri, 20 Nov 2026 20:38:06 -0500
+Subject: [PATCH] Use installed dependencies, and install the core with a
+ pkg-config file
+
+A condensed backport, for nixpkgs, of the upstream PRs listed in the
+comments of the maplibre-native package that uses this patch.
+
+The actual upstreamed versions are much nicer, but backporting them as-is
+would result in much more vendored patch code, so we did this "quick
+and dirty" way instead.
+
+Two of them are already approved and enqueued for merge, on the day I
+opened them, so I feel confident that this vendored patch is temporary.
+---
+ CMakeLists.txt        | 124 +++++++++++++++++++++++++++++++++++-------
+ scripts/license.cmake |   4 ++
+ 2 files changed, 107 insertions(+), 21 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 702be282199..2c85477a29b 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -132,6 +132,54 @@ else()
+     add_library(mbgl-core STATIC)
+ endif()
+ 
++# The installed dependencies, under the names of the vendored ones.
++find_package(PkgConfig REQUIRED)
++find_package(Freetype REQUIRED)
++pkg_check_modules(HARFBUZZ REQUIRED IMPORTED_TARGET harfbuzz)
++find_package(SQLite3 REQUIRED)
++find_package(Boost CONFIG REQUIRED)
++find_package(glslang CONFIG REQUIRED)
++add_library(mbgl-freetype INTERFACE IMPORTED)
++target_link_libraries(mbgl-freetype INTERFACE Freetype::Freetype)
++add_library(mbgl-harfbuzz INTERFACE IMPORTED)
++target_link_libraries(mbgl-harfbuzz INTERFACE PkgConfig::HARFBUZZ)
++add_library(mbgl-vendor-sqlite INTERFACE IMPORTED)
++target_link_libraries(mbgl-vendor-sqlite INTERFACE SQLite3::SQLite3)
++add_library(mbgl-vendor-boost INTERFACE IMPORTED)
++target_link_libraries(mbgl-vendor-boost INTERFACE Boost::headers)
++add_library(glslang INTERFACE IMPORTED)
++target_link_libraries(glslang INTERFACE glslang::glslang)
++# The SPIRV headers are installed under glslang/.
++get_target_property(glslang_include_dirs glslang::glslang INTERFACE_INCLUDE_DIRECTORIES)
++list(TRANSFORM glslang_include_dirs APPEND /glslang)
++add_library(SPIRV INTERFACE IMPORTED)
++target_include_directories(SPIRV INTERFACE ${glslang_include_dirs})
++target_link_libraries(SPIRV INTERFACE glslang::glslang glslang::SPIRV)
++add_library(glslang-default-resource-limits INTERFACE IMPORTED)
++target_link_libraries(glslang-default-resource-limits INTERFACE glslang::glslang-default-resource-limits)
++find_package(VulkanHeaders CONFIG REQUIRED)
++find_package(VulkanMemoryAllocator CONFIG REQUIRED)
++add_library(mbgl-vendor-vulkan-headers INTERFACE IMPORTED)
++target_link_libraries(mbgl-vendor-vulkan-headers INTERFACE Vulkan::Headers)
++add_library(mbgl-vendor-VulkanMemoryAllocator INTERFACE IMPORTED)
++target_link_libraries(mbgl-vendor-VulkanMemoryAllocator INTERFACE GPUOpen::VulkanMemoryAllocator)
++find_package(RapidJSON CONFIG REQUIRED)
++find_package(expected-lite CONFIG REQUIRED)
++find_package(unordered_dense CONFIG REQUIRED)
++find_package(nunicode CONFIG REQUIRED)
++find_path(PROTOZERO_INCLUDE_DIR protozero/pbf_reader.hpp REQUIRED)
++add_library(mbgl-vendor-rapidjson INTERFACE IMPORTED)
++target_link_libraries(mbgl-vendor-rapidjson INTERFACE RapidJSON)
++target_compile_definitions(mbgl-vendor-rapidjson INTERFACE RAPIDJSON_HAS_STDSTRING=1)
++add_library(mbgl-vendor-expected-lite INTERFACE IMPORTED)
++target_link_libraries(mbgl-vendor-expected-lite INTERFACE nonstd::expected-lite)
++add_library(unordered_dense INTERFACE IMPORTED)
++target_link_libraries(unordered_dense INTERFACE unordered_dense::unordered_dense)
++add_library(mbgl-vendor-protozero INTERFACE IMPORTED)
++target_include_directories(mbgl-vendor-protozero INTERFACE ${PROTOZERO_INCLUDE_DIR})
++add_library(mbgl-vendor-nunicode INTERFACE IMPORTED)
++target_link_libraries(mbgl-vendor-nunicode INTERFACE nunicode::nu)
++
+ # Override visibility for mbgl-core when building amalgamation
+ if(MLN_CREATE_AMALGAMATION)
+     target_compile_options(mbgl-core PRIVATE
+@@ -1032,16 +1080,6 @@ if (MLN_TEXT_SHAPING_HARFBUZZ)
+         mbgl-core
+         PRIVATE MLN_TEXT_SHAPING_HARFBUZZ=1
+     )
+-    include(${PROJECT_SOURCE_DIR}/vendor/freetype.cmake)
+-    include(${PROJECT_SOURCE_DIR}/vendor/harfbuzz.cmake)
+-
+-    target_include_directories(
+-        mbgl-core SYSTEM
+-        PUBLIC
+-            ${PROJECT_SOURCE_DIR}/vendor/freetype/include
+-            ${PROJECT_SOURCE_DIR}/vendor/harfbuzz/src
+-    )
+-
+ endif()
+ 
+ target_sources(
+@@ -1109,7 +1147,6 @@ include(${PROJECT_SOURCE_DIR}/vendor/polylabel.cmake)
+ include(${PROJECT_SOURCE_DIR}/vendor/protozero.cmake)
+ include(${PROJECT_SOURCE_DIR}/vendor/tracy.cmake)
+ include(${PROJECT_SOURCE_DIR}/vendor/unique_resource.cmake)
+-include(${PROJECT_SOURCE_DIR}/vendor/unordered_dense.cmake)
+ include(${PROJECT_SOURCE_DIR}/vendor/vector-tile.cmake)
+ include(${PROJECT_SOURCE_DIR}/vendor/wagyu.cmake)
+ include(${PROJECT_SOURCE_DIR}/vendor/metal-cpp.cmake)
+@@ -1162,7 +1199,6 @@ set(EXPORT_TARGETS
+     mbgl-core
+     maplibre-native-base
+     maplibre-native-base-cheap-ruler-cpp
+-    mbgl-vendor-expected-lite
+     mbgl-vendor-kdbush
+     maplibre-native-base-geojson-vt-cpp
+     maplibre-native-base-geojson.hpp
+@@ -1173,21 +1209,17 @@ set(EXPORT_TARGETS
+     mbgl-vendor-supercluster
+     maplibre-native-base-variant
+     mbgl-compiler-options
+-    mbgl-vendor-boost
+     mbgl-vendor-earcut.hpp
+     mbgl-vendor-eternal
+     mbgl-vendor-filesystem
+     mbgl-vendor-metal-cpp
+-    mbgl-vendor-rapidjson
+     mbgl-vendor-parsedate
+     mbgl-vendor-pmtiles
+     mbgl-vendor-polylabel
+-    mbgl-vendor-protozero
+     mbgl-vendor-unique_resource
+     mbgl-vendor-vector-tile
+     mbgl-vendor-wagyu
+     mlt-cpp
+-    unordered_dense
+ )
+ 
+ if(MLN_USE_RUST)
+@@ -1196,9 +1228,6 @@ else()
+     list(APPEND EXPORT_TARGETS mbgl-vendor-csscolorparser)
+ endif()
+ 
+-if(MLN_TEXT_SHAPING_HARFBUZZ)
+-    list(APPEND EXPORT_TARGETS mbgl-freetype mbgl-harfbuzz)
+-endif()
+ 
+ if(TARGET mbgl-vendor-dawn)
+     list(APPEND EXPORT_TARGETS mbgl-vendor-dawn)
+@@ -1219,8 +1248,6 @@ if(_can_export)
+ endif()
+ 
+ if(MLN_WITH_VULKAN)
+-    include(${PROJECT_SOURCE_DIR}/vendor/glslang.cmake)
+-    include(${PROJECT_SOURCE_DIR}/vendor/vulkan.cmake)
+ 
+     target_link_libraries(
+         mbgl-core
+@@ -1295,3 +1322,58 @@ add_subdirectory(${PROJECT_SOURCE_DIR}/benchmark)
+ add_subdirectory(${PROJECT_SOURCE_DIR}/render-test)
+ 
+ include(cmake/mbgl-core-deps.cmake)
++
++# Install the core, with the vendored libraries left and the headers it
++# includes, and a pkg-config file. Its dependencies are in `Libs` and
++# `Requires`, not their `.private` forms, which need `--static`.
++include(GNUInstallDirs)
++set(libraries mbgl-core mbgl-vendor-csscolorparser mbgl-vendor-parsedate mlt-cpp)
++set(header_directories
++    include
++    platform/default/include
++    vendor/maplibre-native-base/include
++    vendor/maplibre-native-base/deps/variant/include
++    vendor/maplibre-native-base/deps/geometry.hpp/include
++    vendor/maplibre-native-base/deps/geojson.hpp/include
++)
++set(pc_libs "")
++set(pc_requires "sqlite3 harfbuzz freetype2 SPIRV-Tools")
++if(APPLE)
++    list(APPEND libraries mbgl-vendor-icu)
++    list(APPEND header_directories platform/darwin/include)
++    set(pc_platform_libs "-framework CoreGraphics -framework CoreLocation -framework CoreImage -framework SystemConfiguration -framework AppKit -framework Metal -lz")
++else()
++    set(pc_platform_libs "-lnu")
++    string(APPEND pc_requires " libcurl libjpeg libpng libuv libwebp zlib icu-uc icu-i18n")
++endif()
++list(TRANSFORM header_directories PREPEND ${PROJECT_SOURCE_DIR}/)
++list(TRANSFORM header_directories APPEND /)
++foreach(library IN LISTS libraries)
++    string(APPEND pc_libs " -l${library}")
++endforeach()
++string(APPEND pc_libs " -lglslang -lglslang-default-resource-limits -lSPIRV")
++string(APPEND pc_libs " ${pc_platform_libs}")
++
++install(TARGETS ${libraries} ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR} COMPONENT core)
++install(
++    DIRECTORY ${header_directories}
++    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
++    COMPONENT core
++    FILES_MATCHING PATTERN "*.h" PATTERN "*.hpp"
++)
++file(
++    GENERATE
++    OUTPUT ${CMAKE_BINARY_DIR}/mbgl-core.pc
++    CONTENT "prefix=${CMAKE_INSTALL_PREFIX}
++libdir=${CMAKE_INSTALL_FULL_LIBDIR}
++includedir=${CMAKE_INSTALL_FULL_INCLUDEDIR}
++
++Name: mbgl-core
++Description: The core library of MapLibre Native
++Version: 0
++Cflags: -I\${includedir}
++Libs: -L\${libdir} ${pc_libs}
++Requires: ${pc_requires}
++"
++)
++install(FILES ${CMAKE_BINARY_DIR}/mbgl-core.pc DESTINATION ${CMAKE_INSTALL_LIBDIR}/pkgconfig COMPONENT core)
+diff --git a/scripts/license.cmake b/scripts/license.cmake
+index 86141540a31..c886e674ebf 100644
+--- a/scripts/license.cmake
++++ b/scripts/license.cmake
+@@ -15,6 +15,10 @@ function(mbgl_generate_license param)
+         endif()
+ 
+         if(TARGET ${LIBRARY})
++            get_target_property(IMPORTED ${LIBRARY} IMPORTED)
++            if(IMPORTED)
++                continue()
++            endif()
+             get_target_property(NAME ${LIBRARY} INTERFACE_MAPLIBRE_NAME)
+             get_target_property(URL ${LIBRARY} INTERFACE_MAPLIBRE_URL)
+             get_target_property(AUTHOR ${LIBRARY} INTERFACE_MAPLIBRE_AUTHOR)
