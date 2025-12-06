From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_qcm_1.1.2_=E2=86=92_1.3.1?=
Date: Sat, 06 Dec 2025 03:30:32 +0000
Message-ID: <464719.c3619406509@nixpkgs.nixlore.dev>
In-Reply-To: <464719@nixpkgs.nixlore.dev>
References: <464719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464719#issuecomment-3619406509
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I must say is that my failure to update is not due to ignorance, but when I added this package, the author was not yet addicted to C++20 (and many cppm had not been written correctly), which resulted in us having to use libstdcxx of gcc15, and clang20 (neither 19 nor 21 worked). This is the closest attempt I have made to the correct answer so far, but because of some issues with our libstdc++, it is still doesn't build.

At the same time, this author uses FetchContent extensively to replace git submodule. Unfortunately, this means that we must manually copy the dependencies every time we update.

They also used asio, but it was not compatible with the latest version (oh my god).
```nix
{
  lib,
  overrideCC,
  llvmPackages_20,
  fetchFromGitHub,
  cmake,
  ninja,
  clang-tools,
  pkg-config,
  protobuf,
  qt6,
  spirv-tools,
  kdsingleapplication,
  curl,
  ffmpeg,
  pegtl,
  cubeb,
  asio_1_32_0,
  gccNGPackages_15,
  gcc15,
  symlinkJoin,
  rsync,
}:

let

  libcxx = symlinkJoin {
    name = "libstdcxx15-holy-shit-i-hate-modern-cpp";
    paths = [
      (lib.getDev gccNGPackages_15.libstdcxx)
    ];

    nativeBuildInputs = [ rsync ];

    postBuild = ''
      rsync -av ${lib.getDev gcc15.cc}/include/c++/${gcc15.version}/ $out/include/
    '';
  };
in

# Clang 19 cannot compile this due to missing '#include <__compare/synth_three_way.h>'
# Clang 21 cannot compile this due to
(overrideCC llvmPackages_20.stdenv (
  llvmPackages_20.clang.override {
    inherit libcxx;
  }
)).mkDerivation
  (finalAttrs: {
    pname = "qcm";
    version = "1.3.1";

    src = fetchFromGitHub {
      owner = "hypengw";
      repo = "Qcm";
      tag = finalAttrs.version;
      hash = "sha256-GNRciVQEW2lChrKvZ8R8uccX5Q/hYiMhaggQBYZ2lj8=";
    };

    patches = [ ./remove_some_vendors.patch ];

    postPatch = ''
      ${lib.concatMapAttrsStringSep ";" (n: v: "cp -r ${v} third_party/${n}") finalAttrs.passthru.vendors}
      chmod -R +rw third_party/
    '';

    nativeBuildInputs = [
      cmake
      ninja # required by cmake module
      clang-tools
      pkg-config
      protobuf # protoc needed by qt6.qtgrpc
      qt6.wrapQtAppsHook
      spirv-tools
    ];

    buildInputs = [
      qt6.qtdeclarative
      qt6.qtsvg
      qt6.qtgrpc
      qt6.qtbase
      kdsingleapplication
      curl
      ffmpeg
      pegtl
      cubeb
      asio_1_32_0 # std::terminate not found?
    ];

    cmakeFlags = [
      (lib.cmakeBool "QCM_BUILD_TESTS" false)
      "-DLLVM_USE_LINKER=lld"
    ];

    # https://github.com/NixOS/nixpkgs/issues/452260
    env.NIX_CFLAGS_COMPILE = toString [
      "-stdlib=libstdc++"
      "-nostdinc++"
      "-Wno-unused-command-line-argument"
      "-B${lib.getLib gccNGPackages_15.libstdcxx}/lib"
      "-isystem ${libcxx}/include"
      # # gccNGPackages_15.gcc.cc or gccNGPackages_15.gcc-unwrapped don't have
      # "-isystem ${lib.getDev gcc15.cc}/include/c++/${gcc15.version}"
    ];

    passthru.vendors = {
      rstd = fetchFromGitHub {
        owner = "hypengw";
        repo = "rstd";
        rev = "dacb8a9e7492c2b6231957c05b8f6fa4152d49cd";
        hash = "sha256-O68HHAu/OYHMFVhMWGSM/MW4ZtruF1W9/luD8aCwaGs=";
      };
      ncrequest = fetchFromGitHub {
        owner = "hypengw";
        repo = "ncrequest";
        rev = "b919f0ad9a85dc006392ebf8802eb4c7df7584a2";
        hash = "sha256-0XHrsistrS9IWl5u95D7PPA4LTEMENwo79EdWWvkLa8=";
      };
      kstore = fetchFromGitHub {
        owner = "hypengw";
        repo = "kstore";
        rev = "45a162c28902af44fe45bdb0a7fadbceb1f81daf";
        hash = "sha256-jL/CMB9xyYRIg1Z2bH8YMUuLaetmbdmWSDYblWlQDuU=";
      };
      qml_material = fetchFromGitHub {
        owner = "hypengw";
        repo = "QmlMaterial";
        rev = "04519159d607c5e7d0ba1745895ddcbb029561d1";
        hash = "sha256-ghH3yDlFJ8JgZP6oj6m5VektBEGyTqPoLdumd6U5jcY=";
      };
      random = fetchFromGitHub {
        owner = "ilqvya";
        repo = "random";
        rev = "6983466aadd1173627b362ff1a297527d9842531";
        hash = "sha256-Kj71K2TGiEjaxx1VP1MWbj/0PZYpMeNZXyrY5/nJxSw=";
      };
    };

    meta = {
      description = "Unofficial Qt client for netease cloud music";
      homepage = "https://github.com/hypengw/Qcm";
      license = lib.licenses.gpl2Plus;
      mainProgram = "Qcm";
      maintainers = with lib.maintainers; [ aleksana ];
      platforms = lib.platforms.linux;
    };
  })

```
And here's the patch:
```patch
diff --git a/app/CMakeLists.txt b/app/CMakeLists.txt
index 7d28feb..77bd17d 100644
--- a/app/CMakeLists.txt
+++ b/app/CMakeLists.txt
@@ -281,8 +281,10 @@ set_target_properties(${PROJECT_NAME} PROPERTIES CXX_SCAN_FOR_MODULES ON
                                                  WIN32_EXECUTABLE FALSE)
 target_compile_definitions(${PROJECT_NAME} PRIVATE "${APP_INFO_MACROS}")
 
+find_package(KDSingleApplication-qt6 REQUIRED)
+
 target_link_libraries(
-  ${PROJECT_NAME} PRIVATE app kdsingleapplication
+  ${PROJECT_NAME} PRIVATE app KDAB::kdsingleapplication
                           "$<LINK_GROUP:RESCAN,core,qcm.log>")
 
 set(APP_DESKTOP assets/Qcm.desktop)
diff --git a/player/CMakeLists.txt b/player/CMakeLists.txt
index accdeab..1f40540 100644
--- a/player/CMakeLists.txt
+++ b/player/CMakeLists.txt
@@ -33,6 +33,6 @@ target_include_directories(
 target_link_libraries(
   player
   PUBLIC core error core.asio ${FFMPEG_TARGETS} rstd::rstd
-  PRIVATE cubeb::cubeb 
+  PRIVATE cubeb
     "$<$<PLATFORM_ID:Windows>:winmm>"
   )
diff --git a/third_party/CMakeLists.txt b/third_party/CMakeLists.txt
index 86dbdf4..747559b 100644
--- a/third_party/CMakeLists.txt
+++ b/third_party/CMakeLists.txt
@@ -36,6 +36,10 @@ else()
   target_include_directories(asio SYSTEM INTERFACE ${ASIO_INCLUDE_DIRS})
 endif()
 
+find_package(pegtl REQUIRED)
+
+if (false)
+
 # pegtl
 if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/pegtl")
   add_subdirectory(pegtl)
@@ -50,6 +54,8 @@ else()
   FetchContent_MakeAvailable(pegtl)
 endif()
 
+endif()
+
 # ncrequest
 if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/ncrequest")
   add_subdirectory(ncrequest)
@@ -104,6 +110,10 @@ else()
 endif()
 add_library(random ALIAS effolkronium_random)
 
+find_package(KDSingleApplication-qt6 REQUIRED)
+
+if (false)
+
 # KDSingleApplication
 set(KDSingleApplication_QT6 ON)
 set(KDSingleApplication_STATIC ON)
@@ -123,7 +133,13 @@ else()
   FetchContent_MakeAvailable(KDSingleApplication)
 endif()
 
+endif()
+
 # cubeb
+find_package(cubeb REQUIRED)
+
+if (false)
+
 set(BUILD_TESTS OFF)
 set(BUILD_TOOLS OFF)
 set(BUNDLE_SPEEX ON)
@@ -145,4 +161,6 @@ if(NOT TARGET cubeb::cubeb)
   add_library(cubeb::cubeb ALIAS cubeb)
 endif()
 
+endif()
+
 add_subdirectory(qr_code)
```
