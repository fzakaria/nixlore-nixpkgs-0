From: "AJ" <ajbarryiii@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.triton-bin: fix CUDA library directory fallback
Date: Mon, 26 Oct 2026 23:01:43 +0000
Message-ID: <579427.patch.231bae80cf2a@nixpkgs.nixlore.dev>
In-Reply-To: <579427@nixpkgs.nixlore.dev>
References: <579427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579427/commits/231bae80cf2a4e310629ecddc1a3945da68fc953
X-GitHub-Login: ajbarryiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcuda_dirs() must return directories as a list. The existing wheel
substitution returns a library filename as a string and removes the
TRITON_LIBCUDA_PATH override. library_dirs() then expands the string into
individual characters, producing linker flags such as -L/ -Lr -Lu -Ln.

Keep Triton's list return and use the NixOS driver directory only when
TRITON_LIBCUDA_PATH is unset or empty. Add a sandbox-compatible passthru
test for the default, explicit override, and library_dirs() contracts.

Assisted-by: OpenAI Codex (GPT-6.1 Sol)
---
 .../development/python-modules/triton/bin.nix | 32 ++++++++++++++++---
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
index cae213d5be59..f2d02abbf443 100644
--- a/pkgs/development/python-modules/triton/bin.nix
+++ b/pkgs/development/python-modules/triton/bin.nix
@@ -5,6 +5,7 @@
   cudaPackages,
   buildPythonPackage,
   fetchurl,
+  runCommand,
   python,
   autoPatchelfHook,
   zlib,
@@ -47,15 +48,12 @@ buildPythonPackage (finalAttrs: {
     mkdir -p $out/${python.sitePackages}/triton/third_party/cuda/bin/
     ln -s ${cudaPackages.cuda_nvcc}/bin/ptxas $out/${python.sitePackages}/triton/third_party/cuda/bin/
   ''
-  # Ugly patch to circumvent the heuristic-based search logic of libcuda.so
+  # Use the NixOS driver directory as the fallback, preserving TRITON_LIBCUDA_PATH.
   + ''
     substituteInPlace "${placeholder "out"}/${python.sitePackages}/triton/backends/nvidia/driver.py" \
       --replace-fail \
         "if env_libcuda_path := knobs.nvidia.libcuda_path:" \
-        "return '${addDriverRunpath.driverLink}/lib/libcuda.so'" \
-      --replace-fail \
-        "return [env_libcuda_path]" \
-        ""
+        "if env_libcuda_path := knobs.nvidia.libcuda_path or '${addDriverRunpath.driverLink}/lib':"
   ''
   + lib.optionalString rocmSupport ''
     substituteInPlace "${placeholder "out"}/${python.sitePackages}/triton/backends/amd/driver.py" \
@@ -64,6 +62,30 @@ buildPythonPackage (finalAttrs: {
         "return '${rocmPackages.clr}/lib/libamdhip64.so'"
   '';
 
+  passthru.tests.libcuda-dirs =
+    runCommand "triton-bin-libcuda-dirs"
+      {
+        nativeBuildInputs = [ (python.withPackages (_: [ finalAttrs.finalPackage ])) ];
+      }
+      ''
+        check_libcuda_dirs() {
+          expected="$1" python - <<'PYTHON'
+        import os
+        from triton.backends.nvidia import driver
+
+        expected = [os.environ["expected"]]
+        assert driver.libcuda_dirs() == expected, driver.libcuda_dirs()
+        assert driver.library_dirs() == [driver.libdevice_dir, *expected], driver.library_dirs()
+        PYTHON
+        }
+
+        unset TRITON_LIBCUDA_PATH
+        check_libcuda_dirs '${addDriverRunpath.driverLink}/lib'
+        TRITON_LIBCUDA_PATH= check_libcuda_dirs '${addDriverRunpath.driverLink}/lib'
+        TRITON_LIBCUDA_PATH="$TMPDIR/custom cuda/lib" check_libcuda_dirs "$TMPDIR/custom cuda/lib"
+        touch "$out"
+      '';
+
   meta = {
     description = "Language and compiler for custom Deep Learning operations";
     homepage = "https://github.com/triton-lang/triton/";
