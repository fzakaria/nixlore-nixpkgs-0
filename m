From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apache-tvm-ffi: build torch-c-dlpack-ext C extension
Date: Sat, 28 Mar 2026 10:13:03 +0000
Message-ID: <504334.patch.b65287f416d2@nixpkgs.nixlore.dev>
In-Reply-To: <504334@nixpkgs.nixlore.dev>
References: <504334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504334/commits/b65287f416d21c2efc0cbecdad2ee26502c16b79
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds building the torch-c-dlpack-ext extension required
by quack-kernels for vLLM 0.17+ CUDA support.
---
 .../python-modules/apache-tvm-ffi/default.nix  | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/apache-tvm-ffi/default.nix b/pkgs/development/python-modules/apache-tvm-ffi/default.nix
index b4cd7aa67562..70c80459100a 100644
--- a/pkgs/development/python-modules/apache-tvm-ffi/default.nix
+++ b/pkgs/development/python-modules/apache-tvm-ffi/default.nix
@@ -9,9 +9,12 @@
   ninja,
   scikit-build-core,
   setuptools-scm,
+  python,
+  build,
 
   # dependencies
   typing-extensions,
+  torch,
 
   # tests
   numpy,
@@ -43,6 +46,8 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     typing-extensions
+    # runtime dependency for torch_c_dlpack_ext
+    torch
   ];
 
   optional-dependencies = {
@@ -59,6 +64,19 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  nativeBuildInputs = [
+    build
+  ];
+
+  # The torch_c_dlpack_ext extension requires tvm-ffi to be installed
+  # before it can be built
+  postInstall = ''
+    pushd addons/torch_c_dlpack_ext
+    pyproject-build --no-isolation --outdir dist/ --wheel
+    ${python.interpreter} -m installer --prefix $out dist/*.whl
+    popd
+  '';
+
   meta = {
     description = "Open ABI and FFI for Machine Learning Systems";
     changelog = "https://github.com/apache/tvm-ffi/releases/tag/${finalAttrs.src.tag}";
