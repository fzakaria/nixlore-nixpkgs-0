From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torch: init at 1.0.0-unstable-2026-10-27
Date: Tue, 22 Jul 2025 23:45:44 +0000
Message-ID: <427598.patch.6e8c1ea369c0@nixpkgs.nixlore.dev>
In-Reply-To: <427598@nixpkgs.nixlore.dev>
References: <427598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427598/commits/6e8c1ea369c0903a3ee7b27cb7772a65334bb378
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torch/git-deps.patch |  73 +++++++++++++++++++
 pkgs/by-name/to/torch/package.nix    | 103 +++++++++++++++++++++++++++
 2 files changed, 176 insertions(+)
 create mode 100644 pkgs/by-name/to/torch/git-deps.patch
 create mode 100644 pkgs/by-name/to/torch/package.nix

diff --git a/pkgs/by-name/to/torch/git-deps.patch b/pkgs/by-name/to/torch/git-deps.patch
new file mode 100644
index 000000000000..b8b9ef5c734f
--- /dev/null
+++ b/pkgs/by-name/to/torch/git-deps.patch
@@ -0,0 +1,73 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index dede181..bd9b65b 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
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
diff --git a/pkgs/by-name/to/torch/package.nix b/pkgs/by-name/to/torch/package.nix
new file mode 100644
index 000000000000..e25531887f77
--- /dev/null
+++ b/pkgs/by-name/to/torch/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  replaceVars,
+  yaml-cpp,
+  tinyxml-2,
+  srcOnly,
+  cmake,
+  installShellFiles,
+  ninja,
+  bzip2,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "torch";
+  version = "1.0.0-unstable-2026-10-27";
+
+  src = fetchFromGitHub {
+    owner = "HarbourMasters";
+    repo = "Torch";
+    rev = "7f5d55f9de53f96e61c11399cb3066f8dd8e835e";
+    hash = "sha256-VGpDpXkG5WNV0wj8Nf26KDZioLnRCK732sBo4T4r92E=";
+  };
+
+  patches = [
+    # Can't fetch these deps in the sandbox
+    # torch fails to build without some specific versions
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
+      dr_libs_src = fetchFromGitHub {
+        owner = "mackron";
+        repo = "dr_libs";
+        rev = "da35f9d6c7374a95353fd1df1d394d44ab66cf01";
+        hash = "sha256-ydFhQ8LTYDBnRTuETtfWwIHZpRciWfqGsZC6SuViEn0=";
+      };
+    })
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    installShellFiles
+    ninja
+  ];
+
+  buildInputs = [
+    bzip2
+    zlib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_ZLIB" true)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin torch
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/HarbourMasters/Torch";
+    description = "Generic asset processor for games";
+    mainProgram = "torch";
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ qubitnano ];
+    license = with lib.licenses; [
+      mit
+      unfree # Reverse engineering
+    ];
+  };
+
+})
