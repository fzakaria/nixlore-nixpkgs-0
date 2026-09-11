From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocmPackages.aotriton: 0.11.1b -> 0.12b
Date: Fri, 11 Sep 2026 16:14:00 +0000
Message-ID: <562330.patch.50b8a9f12151@nixpkgs.nixlore.dev>
In-Reply-To: <562330@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330/commits/50b8a9f12151316889e2889e612048ccb726d864
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #560210

aotriton expects to manually git checkout aiter when building. Patch
cmake to skip the checkout and change aotriton to pull the repository in
as part of the src checkout.
---
 .../aotriton/aiter-no-git-checkout.patch      | 57 +++++++++++++++++++
 .../rocm-modules/aotriton/default.nix         | 48 ++++++++++------
 2 files changed, 88 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/aotriton/aiter-no-git-checkout.patch

diff --git a/pkgs/development/rocm-modules/aotriton/aiter-no-git-checkout.patch b/pkgs/development/rocm-modules/aotriton/aiter-no-git-checkout.patch
new file mode 100644
index 000000000000..60f150f43a2e
--- /dev/null
+++ b/pkgs/development/rocm-modules/aotriton/aiter-no-git-checkout.patch
@@ -0,0 +1,57 @@
+diff --git a/v3src/CMakeLists.txt b/v3src/CMakeLists.txt
+index 8d2f62e..f7eb928 100644
+--- a/v3src/CMakeLists.txt
++++ b/v3src/CMakeLists.txt
+@@ -90,52 +90,6 @@ else()
+   set(AOTRITON_ENABLE_FP32 0)
+ endif()
+ 
+-if(NOT AOTRITON_NOIMAGE_MODE)
+-  find_package(Git REQUIRED)
+-  ## Handle aiter.txt
+-  # CAVEAT: MUST USE GIT TAG OTHERWISE GIT_SHALLOW WILL NOT WORK
+-  execute_process(
+-    COMMAND ${CMAKE_COMMAND} -E cat "${CMAKE_CURRENT_SOURCE_PARENT_DIR}/third_party/aiter.txt"
+-    OUTPUT_VARIABLE AITER_GIT_TAG
+-    OUTPUT_STRIP_TRAILING_WHITESPACE
+-  )
+-  # CAVEAT: FetchContent_Declare is buggy and unsuitable for our needs
+-  #         See https://stackoverflow.com/questions/78237952
+-  set(AITER_DIR "${AOTRITON_V2_BUILD_DIR}/aiter")
+-  if(NOT EXISTS "${AITER_DIR}/.git")
+-    execute_process(
+-      COMMAND ${GIT_EXECUTABLE} clone --depth 1 --branch ${AITER_GIT_TAG}
+-      https://github.com/ROCm/aiter.git
+-      WORKING_DIRECTORY "${AOTRITON_V2_BUILD_DIR}"
+-      COMMAND_ERROR_IS_FATAL ANY
+-    )
+-  else()
+-    # Check current HEAD tag to avoid unnecessary network fetches on every configure
+-    execute_process(
+-      COMMAND ${GIT_EXECUTABLE} describe --tags --exact-match HEAD
+-      WORKING_DIRECTORY "${AITER_DIR}"
+-      RESULT_VARIABLE AITER_DESCRIBE_RESULT
+-      OUTPUT_VARIABLE AITER_CURRENT_TAG
+-      OUTPUT_STRIP_TRAILING_WHITESPACE
+-      ERROR_QUIET
+-    )
+-    if(NOT AITER_DESCRIBE_RESULT EQUAL 0 OR NOT AITER_CURRENT_TAG STREQUAL "${AITER_GIT_TAG}")
+-      execute_process(
+-        COMMAND ${GIT_EXECUTABLE} fetch origin --depth 1 "tag" "${AITER_GIT_TAG}"
+-        WORKING_DIRECTORY "${AITER_DIR}"
+-        COMMAND_ERROR_IS_FATAL ANY
+-      )
+-      # cmake doc: "For sequential execution of multiple commands use multiple
+-      # execute_process calls each with a single COMMAND argument."
+-      execute_process(
+-        COMMAND ${GIT_EXECUTABLE} checkout ${AITER_GIT_TAG}
+-        WORKING_DIRECTORY "${AITER_DIR}"
+-        COMMAND_ERROR_IS_FATAL ANY
+-      )
+-    endif()
+-  endif()
+-endif()
+-
+ ## Generate Bare.* files and shim files
+ execute_process(
+ COMMAND ${CMAKE_COMMAND}
diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
index 3db4fc2021d6..ac125e568a69 100644
--- a/pkgs/development/rocm-modules/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/aotriton/default.nix
@@ -34,27 +34,40 @@ let
   # Pick a single arbitrary target to speed up shim build when we can't support our target
   supportedTargets' =
     if anySupportedTargets then lib.concatStringsSep ";" supportedTargets else "gfx1200";
+  sourceRoot = "aotriton";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aotriton${lib.optionalString (!anySupportedTargets) "-shim"}";
-  version = "0.11.1b";
+  version = "0.12b";
+  inherit sourceRoot;
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "aotriton";
-    tag = finalAttrs.version;
-    hash = "sha256-F7JjyS+6gMdCpOFLldTsNJdVzzVwd6lwW7+V8ZOZfig=";
-    leaveDotGit = true;
-    # fetch all submodules except unused triton submodule that is ~500MB
-    postFetch = ''
-      cd $out
-      git reset --hard HEAD
-      for submodule in $(git config --file .gitmodules --get-regexp path | awk '{print $2}' | grep '^third_party/' | grep -v '^third_party/triton$'); do
-        git submodule update --init --recursive "$submodule"
-      done
-      find "$out" -name .git -print0 | xargs -0 rm -rf
-    '';
-  };
+  srcs = [
+    (fetchFromGitHub {
+      owner = "ROCm";
+      repo = "aotriton";
+      tag = finalAttrs.version;
+      hash = "sha256-KOc+xAoWABjokIEq5n9olpln3JUqVFYGADLwqV/H2Zc=";
+      # for reference false is the default, setting it here to document upstream has an unused triton submodule that is ~500MB we don't want to download.
+      fetchSubmodules = false;
+      name = sourceRoot;
+    })
+    (fetchFromGitHub {
+      owner = "ROCm";
+      repo = "aiter";
+      tag = "v0.1.11";
+      hash = "sha256-e1C/baFYkm1/iuLUCcCLyiHfivRgBb96lnVGH9mOmM0=";
+      name = "aiter";
+    })
+  ];
+
+  # link aiter source where build would normally put it via git checkout
+  postUnpack = ''
+    ln -s aiter ${sourceRoot}/third_party/aiter
+  '';
+
+  patches = [
+    ./aiter-no-git-checkout.patch
+  ];
 
   cmakeBuildType = "RelWithDebInfo";
   separateDebugInfo = true;
@@ -69,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     CFLAGS = "-w -g1 -gz -Wno-c++11-narrowing";
     CXXFLAGS = finalAttrs.env.CFLAGS;
     TRITON_STORE_BINARY_ONLY = 1; # reduce triton disk space usage
+    AOTRITON_GIT_TREESHA1 = "35bfbd0ebe2fd774e97cdc12421592c23f59abfe"; # git rev-parse 'HEAD^{tree}'
   };
 
   nativeBuildInputs = [
