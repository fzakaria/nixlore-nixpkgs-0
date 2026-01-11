From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tinygrad: fix on darwin
Date: Sun, 11 Jan 2026 10:59:25 +0000
Message-ID: <478984.patch.05a0240b24d2@nixpkgs.nixlore.dev>
In-Reply-To: <478984@nixpkgs.nixlore.dev>
References: <478984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478984/commits/05a0240b24d23c7c0731681918f375315ec22838
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index d0e0b2418b1e..395b7f60c403 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -84,15 +84,14 @@ buildPythonPackage rec {
       substituteInPlace tinygrad/runtime/ops_cpu.py \
         --replace-fail "getenv(\"CC\", 'clang')" "'${lib.getExe llvmPackages.clang-unwrapped}'"
     ''
-    + ''
-      substituteInPlace tinygrad/runtime/autogen/libc.py \
-        --replace-fail "ctypes.util.find_library('c')" "'${stdenv.cc.libc}/lib/libc.so.6'"
-    ''
     + ''
       substituteInPlace tinygrad/runtime/support/llvm.py \
         --replace-fail "ctypes.util.find_library('LLVM')" "'${lib.getLib llvmPackages.llvm}/lib/libLLVM.so'"
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace tinygrad/runtime/autogen/libc.py \
+        --replace-fail "ctypes.util.find_library('c')" "'${stdenv.cc.libc}/lib/libc.so.6'"
+
       substituteInPlace tinygrad/runtime/autogen/opencl.py \
         --replace-fail "ctypes.util.find_library('OpenCL')" "'${ocl-icd}/lib/libOpenCL.so'"
     ''
@@ -124,6 +123,8 @@ buildPythonPackage rec {
         --replace-fail "/opt/rocm/" "${rocmPackages.rocm-comgr}/"
     '';
 
+  __propagatedImpureHostDeps = lib.optional stdenv.hostPlatform.isDarwin "/usr/lib/libc.dylib";
+
   build-system = [ setuptools ];
 
   optional-dependencies = {
@@ -251,9 +252,6 @@ buildPythonPackage rec {
       # Fatal Python error: Aborted
       # onnxruntime/capi/_pybind_state.py", line 32 in <module>
       "aarch64-linux"
-
-      # Tests segfault on darwin
-      lib.systems.inspect.patterns.isDarwin
     ];
   };
 }
