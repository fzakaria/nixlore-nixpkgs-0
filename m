From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lighthouse-bk64: init at 1.2.2
Date: Sat, 01 Aug 2026 20:56:25 +0000
Message-ID: <548205.patch.39537f722e24@nixpkgs.nixlore.dev>
In-Reply-To: <548205@nixpkgs.nixlore.dev>
References: <548205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548205/commits/39537f722e2429428936a0dab666c9a5e563d6ad
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Harbour Masters port of Banjo Kazooie

https://github.com/HarbourMasters/Lighthouse
---
 .../li/lighthouse-bk64/dont-fetch-stb.patch   |  49 ++++
 .../by-name/li/lighthouse-bk64/git-deps.patch |  74 +++++
 pkgs/by-name/li/lighthouse-bk64/package.nix   | 271 ++++++++++++++++++
 3 files changed, 394 insertions(+)
 create mode 100644 pkgs/by-name/li/lighthouse-bk64/dont-fetch-stb.patch
 create mode 100644 pkgs/by-name/li/lighthouse-bk64/git-deps.patch
 create mode 100644 pkgs/by-name/li/lighthouse-bk64/package.nix

diff --git a/pkgs/by-name/li/lighthouse-bk64/dont-fetch-stb.patch b/pkgs/by-name/li/lighthouse-bk64/dont-fetch-stb.patch
new file mode 100644
index 000000000000..a0f200866839
--- /dev/null
+++ b/pkgs/by-name/li/lighthouse-bk64/dont-fetch-stb.patch
@@ -0,0 +1,49 @@
+Submodule libultraship contains modified content
+diff --git a/libultraship/cmake/dependencies/common.cmake b/libultraship/cmake/dependencies/common.cmake
+index 7e5c4b6a..3ef7c121 100644
+--- a/libultraship/cmake/dependencies/common.cmake
++++ b/libultraship/cmake/dependencies/common.cmake
+@@ -51,43 +51,6 @@ if(INCLUDE_MPQ_SUPPORT)
+ endif()
+ 
+ #=================== STB ===================
+-set(STB_DIR ${CMAKE_BINARY_DIR}/_deps/stb)
+-set(stb_url "https://github.com/nothings/stb/raw/0bc88af4de5fb022db643c2d8e549a0927749354/stb_image.h")
+-set(stb_expected_hash c54b15a689e6a1f32c75e2ec23afa442e3e0e37e894b73c1974d08679b20dd5c)
+-
+-# file(DOWNLOAD) does not report error pages or truncated bodies, so verify the hash and retry.
+-set(stb_verified FALSE)
+-if(EXISTS "${STB_DIR}/stb_image.h")
+-    file(SHA256 "${STB_DIR}/stb_image.h" stb_actual_hash)
+-    if(stb_actual_hash STREQUAL "${stb_expected_hash}")
+-        set(stb_verified TRUE)
+-    endif()
+-endif()
+-
+-foreach(stb_attempt RANGE 1 4)
+-    if(stb_verified)
+-        break()
+-    endif()
+-    if(stb_attempt GREATER 1)
+-        message(STATUS "Retrying stb_image.h download (attempt ${stb_attempt})")
+-        execute_process(COMMAND ${CMAKE_COMMAND} -E sleep 3)
+-    endif()
+-    file(DOWNLOAD "${stb_url}" "${STB_DIR}/stb_image.h" STATUS stb_status)
+-    file(SHA256 "${STB_DIR}/stb_image.h" stb_actual_hash)
+-    if(stb_actual_hash STREQUAL "${stb_expected_hash}")
+-        set(stb_verified TRUE)
+-    else()
+-        list(GET stb_status 1 stb_error)
+-        message(STATUS "stb_image.h download failed: ${stb_error}")
+-    endif()
+-endforeach()
+-
+-if(NOT stb_verified)
+-    message(FATAL_ERROR "Failed to download a valid stb_image.h from ${stb_url}")
+-endif()
+-
+-file(WRITE "${STB_DIR}/stb_impl.c" "#define STB_IMAGE_IMPLEMENTATION\n#include \"stb_image.h\"")
+-
+ add_library(stb STATIC)
+ 
+ target_sources(stb PRIVATE
diff --git a/pkgs/by-name/li/lighthouse-bk64/git-deps.patch b/pkgs/by-name/li/lighthouse-bk64/git-deps.patch
new file mode 100644
index 000000000000..84e5c62de191
--- /dev/null
+++ b/pkgs/by-name/li/lighthouse-bk64/git-deps.patch
@@ -0,0 +1,74 @@
+Submodule Torch contains modified content
+diff --git a/Torch/CMakeLists.txt b/Torch/CMakeLists.txt
+index dede181..bd9b65b 100644
+--- a/Torch/CMakeLists.txt
++++ b/Torch/CMakeLists.txt
+@@ -70,8 +70,7 @@ if(USE_STANDALONE)
+     # Because libgfxd is not a CMake project, we have to manually fetch it and add it to the build
+     FetchContent_Declare(
+         libgfxd
+-        GIT_REPOSITORY https://github.com/glankk/libgfxd.git
+-        GIT_TAG 96fd3b849f38b3a7c7b7f3ff03c5921d328e6cdf
++        URL @libgfxd_src@
+     )
+ 
+     FetchContent_GetProperties(libgfxd)
+@@ -89,9 +88,7 @@ endif()
+ # Audio decoding for the soundfont importer; header-only
+ FetchContent_Declare(
+     dr_libs
+-    GIT_REPOSITORY https://github.com/mackron/dr_libs.git
+-    GIT_TAG da35f9d6c7374a95353fd1df1d394d44ab66cf01
+-    GIT_SUBMODULES ""
++    URL @dr_libs_src@
+ )
+ FetchContent_MakeAvailable(dr_libs)
+ include_directories(${dr_libs_SOURCE_DIR})
+@@ -347,8 +344,7 @@ set(YAML_CPP_BUILD_TESTS OFF)
+ set(YAML_CPP_DISABLE_UNINSTALL ON)
+ FetchContent_Declare(
+     yaml-cpp
+-    GIT_REPOSITORY https://github.com/jbeder/yaml-cpp.git
+-    GIT_TAG yaml-cpp-0.9.0
++    URL @yaml-cpp_src@
+ )
+ set(YAML_CPP_BUILD_TESTS OFF)
+ FetchContent_MakeAvailable(yaml-cpp)
+@@ -368,8 +364,7 @@ if(USE_STANDALONE)
+ 	if(NOT spdlog_FOUND)
+ 		FetchContent_Declare(
+ 			spdlog
+-			GIT_REPOSITORY https://github.com/gabime/spdlog.git
+-			GIT_TAG 79524ddd08a4ec981b7fea76afd08ee05f83755d
++            URL @spdlog_src@
+ 		)
+ 
+ 		FetchContent_MakeAvailable(spdlog)
+@@ -411,14 +406,14 @@ endif()
+ set(tinyxml2_BUILD_TESTING OFF)
+ FetchContent_Declare(
+     tinyxml2
+-    GIT_REPOSITORY https://github.com/leethomason/tinyxml2.git
+-    GIT_TAG 10.0.0
++    URL @tinyxml2_src@
+     OVERRIDE_FIND_PACKAGE
+ )
+ FetchContent_MakeAvailable(tinyxml2)
+ 
+ # Link zlib
+-if(EMSCRIPTEN OR ANDROID)
++option(USE_SYSTEM_ZLIB OFF)
++if(USE_SYSTEM_ZLIB OR EMSCRIPTEN OR ANDROID)
+     find_package(ZLIB REQUIRED)
+     set(TORCH_ZLIB_TARGET ZLIB::ZLIB)
+ else()
+@@ -429,8 +424,7 @@ else()
+ 
+     FetchContent_Declare(
+         zlib
+-        GIT_REPOSITORY https://github.com/madler/zlib.git
+-        GIT_TAG v1.3.1
++        URL @zlib_src@
+         OVERRIDE_FIND_PACKAGE
+     )
+     FetchContent_MakeAvailable(zlib)
diff --git a/pkgs/by-name/li/lighthouse-bk64/package.nix b/pkgs/by-name/li/lighthouse-bk64/package.nix
new file mode 100644
index 000000000000..392aecbbe1fc
--- /dev/null
+++ b/pkgs/by-name/li/lighthouse-bk64/package.nix
@@ -0,0 +1,271 @@
+{
+  lib,
+  fetchFromGitHub,
+  applyPatches,
+  lighthouse-bk64,
+  writeTextFile,
+  stdenv,
+  replaceVars,
+  srcOnly,
+  tinyxml-2,
+  cmake,
+  copyDesktopItems,
+  installShellFiles,
+  lsb-release,
+  makeWrapper,
+  ninja,
+  pkg-config,
+  python3,
+  libopus,
+  opusfile,
+  libGL,
+  libogg,
+  libvorbis,
+  libx11,
+  libzip,
+  nlohmann_json,
+  SDL2,
+  SDL2_net,
+  spdlog,
+  zenity,
+  zlib,
+  stb,
+  sdl_gamecontrollerdb,
+  makeDesktopItem,
+}:
+
+let
+
+  # The following are either normally fetched during build time or a specific version is required
+
+  dr_libs = fetchFromGitHub {
+    owner = "mackron";
+    repo = "dr_libs";
+    rev = "da35f9d6c7374a95353fd1df1d394d44ab66cf01";
+    hash = "sha256-ydFhQ8LTYDBnRTuETtfWwIHZpRciWfqGsZC6SuViEn0=";
+  };
+
+  imgui' = applyPatches {
+    src = fetchFromGitHub {
+      owner = "ocornut";
+      repo = "imgui";
+      tag = "v1.91.9b-docking";
+      hash = "sha256-mQOJ6jCN+7VopgZ61yzaCnt4R1QLrW7+47xxMhFRHLQ=";
+    };
+    patches = [
+      "${lighthouse-bk64.src}/libultraship/cmake/dependencies/patches/imgui-fixes-and-config.patch"
+    ];
+  };
+
+  monocypher = fetchFromGitHub {
+    owner = "LoupVaillant";
+    repo = "Monocypher";
+    rev = "0d85f98c9d9b0227e42cf795cb527dff372b40a4";
+    hash = "sha256-RrM8Ep/CM7U5Q4+4FAHfBknb6b0upohoiqy4f7eMye0=";
+  };
+
+  prism = fetchFromGitHub {
+    owner = "KiritoDv";
+    repo = "prism-processor";
+    rev = "1de054450e7b3c5f777d2e3dfcb228ad120c329d";
+    hash = "sha256-5MlscqbKlUm4nYW+Obf5KlnUdtHK/xlDUc4wxr52ySM=";
+  };
+
+  stb_impl = writeTextFile {
+    name = "stb_impl.c";
+    text = ''
+      #define STB_IMAGE_IMPLEMENTATION
+      #include "stb_image.h"
+    '';
+  };
+
+  thread_pool = fetchFromGitHub {
+    owner = "bshoshany";
+    repo = "thread-pool";
+    tag = "v4.1.0";
+    hash = "sha256-zhRFEmPYNFLqQCfvdAaG5VBNle9Qm8FepIIIrT9sh88=";
+  };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lighthouse-bk64";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "HarbourMasters";
+    repo = "lighthouse";
+    tag = finalAttrs.version;
+    hash = "sha256-lAeVGOxBSNo2EAXiysNscx08hv+LONsNXNS6X042Zb0=";
+    fetchSubmodules = true;
+    deepClone = true;
+    postFetch = ''
+      cd $out
+      git branch --show-current > GIT_BRANCH
+      git rev-parse --short=7 HEAD > GIT_COMMIT_HASH
+      (git describe --tags --abbrev=0 --exact-match HEAD 2>/dev/null || echo "") > GIT_COMMIT_TAG
+      rm -rf .git
+    '';
+  };
+
+  patches = [
+    # Don't fetch stb as we will patch our own
+    ./dont-fetch-stb.patch
+
+    # Can't fetch these torch deps in the sandbox
+    (replaceVars ./git-deps.patch {
+      libgfxd_src = fetchFromGitHub {
+        owner = "glankk";
+        repo = "libgfxd";
+        rev = "96fd3b849f38b3a7c7b7f3ff03c5921d328e6cdf";
+        hash = "sha256-dedZuV0BxU6goT+rPvrofYqTz9pTA/f6eQcsvpDWdvQ=";
+      };
+      spdlog_src = fetchFromGitHub {
+        owner = "gabime";
+        repo = "spdlog";
+        rev = "79524ddd08a4ec981b7fea76afd08ee05f83755d";
+        hash = "sha256-bL3hQmERXNwGmDoi7+wLv/TkppGhG6cO47k1iZvJGzY=";
+      };
+      yaml-cpp_src = fetchFromGitHub {
+        owner = "jbeder";
+        repo = "yaml-cpp";
+        rev = "56e3bb550c91fd7005566f19c079cb7a503223cf"; # 0.9.0
+        hash = "sha256-+FOsPQY44h1g9tEw3O281LkiYKXdW2jnFKw+oTRkhGw=";
+      };
+      tinyxml2_src = srcOnly tinyxml-2;
+      zlib_src = fetchFromGitHub {
+        owner = "madler";
+        repo = "zlib";
+        tag = "v1.3.1";
+        hash = "sha256-TkPLWSN5QcPlL9D0kc/yhH0/puE9bFND24aj5NVDKYs=";
+      };
+      dr_libs_src = dr_libs;
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    installShellFiles
+    lsb-release
+    makeWrapper
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    (lib.getDev libopus)
+    (lib.getDev opusfile)
+    libGL
+    libogg
+    libvorbis
+    libx11
+    libzip
+    nlohmann_json
+    SDL2
+    SDL2_net
+    spdlog
+    tinyxml-2
+    zenity
+    zlib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_ZLIB" true)
+    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_DR_LIBS" "${dr_libs}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_IMGUI" "${imgui'}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MONOCYPHER" "${monocypher}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_PRISM" "${prism}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_THREADPOOL" "${thread_pool}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TINYXML2" "${tinyxml-2}")
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Linking fails without this
+  hardeningDisable = [ "format" ];
+
+  preConfigure = ''
+    # mirror bk's stb
+    mkdir stb
+    cp ${stb}/include/stb/stb_image.h ./stb/stb_image.h
+    cp ${stb_impl} ./stb/${stb_impl.name}
+    substituteInPlace libultraship/cmake/dependencies/common.cmake \
+      --replace-fail "\''${STB_DIR}" "$(readlink -f ./stb)"
+  '';
+
+  postPatch = ''
+    substituteInPlace src/port/build.c.in \
+    --replace-fail "@CMAKE_PROJECT_GIT_BRANCH@" "$(cat GIT_BRANCH)" \
+    --replace-fail "@CMAKE_PROJECT_GIT_COMMIT_HASH@" "$(cat GIT_COMMIT_HASH)" \
+    --replace-fail "@CMAKE_PROJECT_GIT_COMMIT_TAG@" "$(cat GIT_COMMIT_TAG)"
+
+    # We need to use GetAppDirectoryPath on nix or else it crashes
+    substituteInPlace src/port/Game.cpp \
+    --replace-fail "std::string base = Ship::Context::GetAppBundlePath();" "std::string base = Ship::Context::GetAppDirectoryPath();"
+
+    substituteInPlace CMakeLists.txt \
+    --replace-fail "https://raw.githubusercontent.com/mdqinc/SDL_GameControllerDB/master/gamecontrollerdb.txt" \
+    "file://${sdl_gamecontrollerdb}/share/gamecontrollerdb.txt"
+
+  '';
+
+  postBuild = ''
+    cp -R ../port port_staging
+    cp -R ../libultraship/src/fast/shaders port_staging/shaders
+    ./TorchExternal/src/TorchExternal-build/torch pack port_staging lighthouse.o2r o2r
+  '';
+
+  postInstall = ''
+    installBin Lighthouse
+    mkdir -p $out/share/lighthouse-bk64
+    cp -r ../assets $out/share/lighthouse-bk64/
+    install -Dm644 -t $out/share/lighthouse-bk64 {lighthouse.o2r,config.yml,gamecontrollerdb.txt}
+    install -Dm644 ../res/logo.png $out/share/icons/hicolor/256x256/apps/lighthouse-bk64.png
+  '';
+
+  # lighthouse-bk64 needs a working directory
+  postFixup = ''
+    wrapProgram $out/bin/Lighthouse \
+      --prefix PATH ":" ${lib.makeBinPath [ zenity ]} \
+      --run 'mkdir -p ~/.local/share/lighthouse-bk64' \
+      --run "ln -sf $out/share/lighthouse-bk64/lighthouse.o2r ~/.local/share/lighthouse-bk64/lighthouse.o2r" \
+      --run "ln -sf $out/share/lighthouse-bk64/config.yml ~/.local/share/lighthouse-bk64/config.yml" \
+      --run "ln -sfT $out/share/lighthouse-bk64/assets ~/.local/share/lighthouse-bk64/assets" \
+      --run "ln -sf $out/share/lighthouse-bk64/gamecontrollerdb.txt ~/.local/share/lighthouse-bk64/gamecontrollerdb.txt" \
+      --run 'cd ~/.local/share/lighthouse-bk64'
+    rm -r $out/assets
+    rm $out/config.yml $out/lighthouse.o2r $out/gamecontrollerdb.txt
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "lighthouse-bk64";
+      icon = "lighthouse-bk64";
+      exec = "Lighthouse";
+      comment = finalAttrs.meta.description;
+      desktopName = "Lighthouse";
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta = {
+    homepage = "https://github.com/HarbourMasters/Lighthouse";
+    description = "Harbour Masters port of Banjo Kazooie";
+    mainProgram = "Lighthouse";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      qubitnano
+    ];
+    license = with lib.licenses; [
+      # libultraship, thread_pool
+      mit
+      # Lighthouse
+      cc0
+      # Reverse engineering
+      unfree
+    ];
+  };
+})
