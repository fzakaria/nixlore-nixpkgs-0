From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-cpp-python: disable removeStubsFromRunpathHook to fix import when cudaSupport is enabled
Date: Sun, 07 Dec 2025 12:01:15 +0000
Message-ID: <468659.patch.c8cb3ca5f3d1@nixpkgs.nixlore.dev>
In-Reply-To: <468659@nixpkgs.nixlore.dev>
References: <468659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468659/commits/c8cb3ca5f3d163e32fd3de4c3dc7574a79cfddb6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-cpp-python/default.nix               | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index 27781bd0c2c2..48b3d3151c3b 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -129,13 +129,17 @@ buildPythonPackage rec {
     "test_real_llama"
   ];
 
-  pythonImportsCheck = lib.optionals (!cudaSupport) [
-    # `libllama.so` is loaded at import time, and failing when cudaSupport is enabled as the cuda
-    # driver is missing in the sandbox:
-    # RuntimeError: Failed to load shared library '/nix/store/...-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/lib/libllama.so':
-    # libcuda.so.1: cannot open shared object file: No such file or directory
-    "llama_cpp"
-  ];
+  # Hacky way to disable removeStubsFromRunpathHook
+  # We need the stubs as `import llama_cpp` attempts to load libcuda.so.1, which is not available in the sandbox.
+  # It causes the following crash:
+  # RuntimeError: Failed to load shared library '/nix/store/...-python3.13-llama-cpp-python-0.3.16/lib/python3.13/site-packages/llama_cpp/lib/libllama.so':
+  # libcuda.so.1: cannot open shared object file: No such file or directory
+  # TODO (@GaetanLepage) Introduce a cleaner toggle into removeStubsFromRunpathHook
+  env = lib.optionalAttrs cudaSupport {
+    removeStubsFromRunpathHookOnce = "1";
+  };
+
+  pythonImportsCheck = [ "llama_cpp" ];
 
   passthru = {
     updateScript = gitUpdater {
