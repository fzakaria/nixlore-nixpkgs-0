From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.aotriton: 0.12b -> 0.13b
Date: Sat, 07 Nov 2026 03:15:11 +0000
Message-ID: <584256.patch.efbbd3e15fd4@nixpkgs.nixlore.dev>
In-Reply-To: <584256@nixpkgs.nixlore.dev>
References: <584256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584256/commits/efbbd3e15fd4835c659ea971d79094468ba35733
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocm-modules/aotriton/default.nix         | 33 +++++++++++--------
 .../rocm-modules/aotriton/pip.patch           | 13 ++++++++
 .../aotriton/use-response-file.patch          | 11 +++++++
 3 files changed, 43 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/aotriton/pip.patch
 create mode 100644 pkgs/development/rocm-modules/aotriton/use-response-file.patch

diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
index 1b3e6954eae7..9576d8d2cbfa 100644
--- a/pkgs/development/rocm-modules/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/aotriton/default.nix
@@ -26,20 +26,27 @@ let
     # some gfx1100 kernels fail with error: branch size exceeds simm16
     # but build proceeds and those ops will fallback so it's ok
     "gfx1100"
-    "gfx1151"
+    "gfx1101"
+    "gfx1102"
+    "gfx1103"
     "gfx1150"
-    "gfx1201"
+    "gfx1151"
+    "gfx1152"
+    "gfx1153"
     "gfx1200"
+    "gfx1201"
+    "gfx1250"
   ] gpuTargets;
   anySupportedTargets = supportedTargets != [ ];
   # Pick a single arbitrary target to speed up shim build when we can't support our target
   supportedTargets' =
     if anySupportedTargets then lib.concatStringsSep ";" supportedTargets else "gfx1200";
   sourceRoot = "aotriton";
+  suffix = if !anySupportedTargets then "-shim" else "${clr.gpuArchSuffix}";
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "aotriton${lib.optionalString (!anySupportedTargets) "-shim"}";
-  version = "0.12b";
+  pname = "aotriton${suffix}";
+  version = "0.13b";
   inherit sourceRoot;
 
   srcs = [
@@ -47,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "ROCm";
       repo = "aotriton";
       tag = finalAttrs.version;
-      hash = "sha256-KOc+xAoWABjokIEq5n9olpln3JUqVFYGADLwqV/H2Zc=";
+      hash = "sha256-yFOZ0DwpHZo26IxNO5izZlkfBfE0KNd5mYOdmts8Mg8=";
       # for reference false is the default, setting it here to document upstream has an unused triton submodule that is ~500MB we don't want to download.
       fetchSubmodules = false;
       name = sourceRoot;
@@ -68,18 +75,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./aiter-no-git-checkout.patch
+    ./pip.patch
+    ./use-response-file.patch
     # Backport of "flash: make empty composed offsets one-element tensors for
     # Triton 3.9" (merged upstream as part of fb3d390, the 0.15b release).
-    # 0.12b predates the tritonsrc -> modules/flash/kernel move, so the path in
-    # the upstream commit has to be rewritten to the one 0.12b actually has.
     (fetchpatch2 {
       name = "triton-3.9-composed-tensors.patch";
       url = "https://github.com/ROCm/aotriton/commit/ab24ced82e999dfaf05dfee46f6da50ca2c0561f.patch?full_index=1";
-      hash = "sha256-t4wwbEuuM0RPpyIvY3QaQAXHkCbSXA41tx0SxVgjn9o=";
-      postFetch = ''
-        substituteInPlace $out \
-          --replace-fail 'modules/flash/kernel/composed_tensors.py' 'tritonsrc/composed_tensors.py'
-      '';
+      hash = "sha256-63cd9xeoD9UnHmJEef0cfTqrF7wW05tDyqckkvdfJFY=";
     })
   ];
 
@@ -96,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     CFLAGS = "-w -g1 -gz -Wno-c++11-narrowing";
     CXXFLAGS = finalAttrs.env.CFLAGS;
     TRITON_STORE_BINARY_ONLY = 1; # reduce triton disk space usage
-    AOTRITON_GIT_TREESHA1 = "35bfbd0ebe2fd774e97cdc12421592c23f59abfe"; # git rev-parse 'HEAD^{tree}'
+    AOTRITON_GIT_TREESHA1 = "0a9c220761603465c794bc6522564452d43ebc23"; # git rev-parse 'HEAD^{tree}'
     TRITON_DEFAULT_FP_FUSION = "1"; # Silence warning introduced in triton 3.9 https://github.com/triton-lang/triton/pull/12479
   };
 
@@ -124,7 +127,9 @@ stdenv.mkDerivation (finalAttrs: {
     pluggy
     pybind11
     pandas
+    pip
     triton
+    virtualenv
   ]);
 
   # Excerpt from README:
@@ -134,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
   # This builds+installs
   installPhase = ''
     runHook preInstall
-    ninja install
+    ninja install -j$NIX_BUILD_CORES
     runHook postInstall
   '';
   # tests are intended to be ran manually as test/ python scripts and need accelerator
diff --git a/pkgs/development/rocm-modules/aotriton/pip.patch b/pkgs/development/rocm-modules/aotriton/pip.patch
new file mode 100644
index 000000000000..1542a8a87b23
--- /dev/null
+++ b/pkgs/development/rocm-modules/aotriton/pip.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index aba57b4..5b2f869 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -236,7 +236,7 @@ execute_process(COMMAND ${CMAKE_COMMAND} -E env VIRTUAL_ENV=${VENV_DIR} "${VENV_
+ # disposable and a non-editable install avoids leaking a .pth into the user's tree.
+ # Configure-time (execute_process) because aotriton.generate is invoked at configure
+ # time below (it must already be importable).
+-execute_process(COMMAND ${CMAKE_COMMAND} -E env VIRTUAL_ENV=${VENV_DIR} "${VENV_BIN_PYTHON}" -m pip install "${CMAKE_CURRENT_LIST_DIR}"
++execute_process(COMMAND ${CMAKE_COMMAND} -E env VIRTUAL_ENV=${VENV_DIR} "${VENV_BIN_PYTHON}" -m pip install --no-build-isolation "${CMAKE_CURRENT_LIST_DIR}"
+   COMMAND_ERROR_IS_FATAL ANY)
+ 
+ set(ALL_TRITON_SOS "")
diff --git a/pkgs/development/rocm-modules/aotriton/use-response-file.patch b/pkgs/development/rocm-modules/aotriton/use-response-file.patch
new file mode 100644
index 000000000000..3f0370b7c73c
--- /dev/null
+++ b/pkgs/development/rocm-modules/aotriton/use-response-file.patch
@@ -0,0 +1,11 @@
+diff --git a/v3src/CMakeLists.txt b/v3src/CMakeLists.txt
+--- a/v3src/CMakeLists.txt
++++ b/v3src/CMakeLists.txt
+@@ -365,6 +365,7 @@ file(STRINGS "${AOTRITON_V2_BUILD_DIR}/Bare.shim" SHIM_CC_FILES ENCODING UTF-8)
+ aux_source_directory(. CC_FILES)
+ aux_source_directory(flash/ FLASH_CC_FILES)
+ aux_source_directory(flash/aiter FLASH_AITER_CC_FILES)
+ add_library(aotriton_v2 SHARED ${SHIM_CC_FILES} ${CC_FILES} ${FLASH_CC_FILES} ${FLASH_AITER_CC_FILES})
++set_property(TARGET aotriton_v2 PROPERTY RULE_LAUNCH_LINK "env NIX_CC_USE_RESPONSE_FILE=1")
+ set_target_properties(aotriton_v2 PROPERTIES LINKER_LANGUAGE CXX)
+ target_link_libraries(aotriton_v2 PRIVATE ${CMAKE_DL_LIBS})
