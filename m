From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.tokenspeed-triton: 3.7.10.post20260531 -> 3.8.10.post20260920
Date: Tue, 15 Sep 2026 08:30:30 +0000
Message-ID: <563508.patch.112e0cf6d3ae@nixpkgs.nixlore.dev>
In-Reply-To: <563508@nixpkgs.nixlore.dev>
References: <563508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563508/commits/112e0cf6d3ae87c4fbe3f41ddd6beab0b6f3095a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lightseekorg/triton/compare/v3.7.10.post20260531...v3.8.10.post20260920
---
 .../tokenspeed-triton/default.nix             | 28 +++++++------------
 1 file changed, 10 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/tokenspeed-triton/default.nix b/pkgs/development/python-modules/tokenspeed-triton/default.nix
index 25c767a3bea0..90de9eda745c 100644
--- a/pkgs/development/python-modules/tokenspeed-triton/default.nix
+++ b/pkgs/development/python-modules/tokenspeed-triton/default.nix
@@ -20,7 +20,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "tokenspeed-triton";
-  version = "3.7.10.post20260531";
+  version = "3.8.10.post20260920";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "lightseekorg";
     repo = "triton";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xsV63z2NtB5BM0rF0J+cnMH2RYzoWkpsSXHQI2nIEdQ=";
+    hash = "sha256-IsPm9yrtTTAzjsrFAfZOLSthCHi8akUemv2jZI6SuVM=";
   };
 
   postPatch = ''
@@ -40,20 +40,6 @@ buildPythonPackage (finalAttrs: {
     substituteInPlace pyproject.toml \
       --replace-fail "cmake>=3.20,<4.0" "cmake>=3.20" \
       --replace-fail "nanobind==2.10.2" "nanobind>=2.10.2"
-  ''
-
-  # nanobind >= 2.13 also requires the `Python::Interpreter`
-  # target, which upstream's `find_package(Python3)` ->
-  # `find_package(Python)` bridge misses:
-  # https://github.com/wjakob/nanobind/commit/706131bef6771ad3634b1d772f029f65b7ea8bd2
-  + ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail \
-        'if(NOT TARGET Python::Module)' \
-        'if(NOT TARGET Python::Interpreter)
-      add_executable(Python::Interpreter ALIAS Python3::Interpreter)
-    endif()
-    if(NOT TARGET Python::Module)'
   '';
 
   build-system = [
@@ -69,7 +55,7 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  # https://github.com/lightseekorg/triton/blob/v3.7.10.post20260531/.github/workflows/wheels.yml#L109-L117
+  # https://github.com/lightseekorg/triton/blob/v3.8.10.post20260920/.github/workflows/wheels.yml#L110-L118
   env = {
     TRITON_OFFLINE_BUILD = true;
     TRITON_BUILD_RELEASE = true;
@@ -77,7 +63,13 @@ buildPythonPackage (finalAttrs: {
     TRITON_STABLE_ABI = pythonAtLeast "3.12";
     LLVM_SYSPATH = tokenspeed-triton-llvm;
     JSON_SYSPATH = nlohmann_json;
-    NIX_CFLAGS_COMPILE = "-Wno-stringop-overflow";
+    # Skip building the AMD codegen library, which requires its own pinned LLVM (cmake/amd-llvm-info.json).
+    # It is only dlopen'ed at runtime by the AMD backend.
+    TRITON_AMD_CODEGEN_PATH = "/dev/null";
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-stringop-overflow"
+      "-Wno-free-nonheap-object"
+    ];
   };
 
   buildInputs = [
