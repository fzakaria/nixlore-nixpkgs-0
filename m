From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.triton: cosmetic change of passthru
Date: Sun, 26 Oct 2025 12:26:43 +0000
Message-ID: <455822.patch.3a4956750d3a@nixpkgs.nixlore.dev>
In-Reply-To: <455822@nixpkgs.nixlore.dev>
References: <455822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455822/commits/3a4956750d3ab8fae6e6ea8626d67d2e86ab9431
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/triton/default.nix         | 239 ++++++++----------
 1 file changed, 110 insertions(+), 129 deletions(-)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index aa207c24b23a..1ce10a4dcafd 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -194,135 +194,116 @@ buildPythonPackage rec {
     "triton.language"
   ];
 
-  passthru.gpuCheck = stdenv.mkDerivation {
-    pname = "triton-pytest";
-    inherit (triton) version src;
-
-    requiredSystemFeatures = [ "cuda" ];
-
-    nativeBuildInputs = [
-      (python.withPackages (ps: [
-        ps.scipy
-        ps.torchWithCuda
-        ps.triton-cuda
-      ]))
-    ];
-
-    dontBuild = true;
-    nativeCheckInputs = [
-      pytestCheckHook
-      writableTmpDirAsHomeHook
-    ];
-
-    doCheck = true;
-
-    preCheck = ''
-      cd python/test/unit
-    '';
-    checkPhase = "pytestCheckPhase";
-
-    installPhase = "touch $out";
-  };
-
-  passthru.tests = {
-    # Ultimately, torch is our test suite:
-    inherit torchWithRocm;
-
-    # Test that _get_path_to_hip_runtime_dylib works when ROCm is available at runtime
-    rocm-libamdhip64-path =
-      runCommand "triton-rocm-libamdhip64-path-test"
-        {
-          buildInputs = [
-            triton
-            python
-            rocmPackages.clr
-          ];
-        }
-        ''
-          python -c "
-          import os
-          import triton
-          path = triton.backends.amd.driver._get_path_to_hip_runtime_dylib()
-          print(f'libamdhip64 path: {path}')
-          assert os.path.exists(path)
-          " && touch $out
-        '';
-
-    # Test that path_to_rocm_lld works when ROCm is available at runtime
-    # Remove this after `[AMD] Use lld library API #7548` makes it into a release
-    rocm-lld-path =
-      runCommand "triton-rocm-lld-test"
-        {
-          buildInputs = [
-            triton
-            python
-            rocmPackages.clr
-          ];
-        }
-        ''
-          python -c "
-          import os
-          import triton
-          path = triton.backends.backends['amd'].compiler.path_to_rocm_lld()
-          print(f'ROCm LLD path: {path}')
-          assert os.path.exists(path)
-          " && touch $out
-        '';
-
-    # Test as `nix run -f "<nixpkgs>" python3Packages.triton.tests.axpy-cuda`
-    # or, using `programs.nix-required-mounts`, as `nix build -f "<nixpkgs>" python3Packages.triton.tests.axpy-cuda.gpuCheck`
-    axpy-cuda =
-      cudaPackages.writeGpuTestPython
-        {
-          libraries = ps: [
-            ps.triton
-            ps.torch-no-triton
-          ];
-        }
-        ''
-          # Adopted from Philippe Tillet https://triton-lang.org/main/getting-started/tutorials/01-vector-add.html
-
-          import triton
-          import triton.language as tl
-          import torch
-          import os
-
-          @triton.jit
-          def axpy_kernel(n, a: tl.constexpr, x_ptr, y_ptr, out, BLOCK_SIZE: tl.constexpr):
-            pid = tl.program_id(axis=0)
-            block_start = pid * BLOCK_SIZE
-            offsets = block_start + tl.arange(0, BLOCK_SIZE)
-            mask = offsets < n
-            x = tl.load(x_ptr + offsets, mask=mask)
-            y = tl.load(y_ptr + offsets, mask=mask)
-            output = a * x + y
-            tl.store(out + offsets, output, mask=mask)
-
-          def axpy(a, x, y):
-            output = torch.empty_like(x)
-            assert x.is_cuda and y.is_cuda and output.is_cuda
-            n_elements = output.numel()
-
-            def grid(meta):
-              return (triton.cdiv(n_elements, meta['BLOCK_SIZE']), )
-
-            axpy_kernel[grid](n_elements, a, x, y, output, BLOCK_SIZE=1024)
-            return output
-
-          if __name__ == "__main__":
-            if os.environ.get("HOME", None) == "/homeless-shelter":
-              os.environ["HOME"] = os.environ.get("TMPDIR", "/tmp")
-            if "CC" not in os.environ:
-              os.environ["CC"] = "${lib.getExe' cudaPackages.backendStdenv.cc "cc"}"
-            torch.manual_seed(0)
-            size = 12345
-            x = torch.rand(size, device='cuda')
-            y = torch.rand(size, device='cuda')
-            output_torch = 3.14 * x + y
-            output_triton = axpy(3.14, x, y)
-            assert output_torch.sub(output_triton).abs().max().item() < 1e-6
-            print("Triton axpy: OK")
-        '';
+  passthru = {
+    gpuCheck = stdenv.mkDerivation {
+      pname = "triton-pytest";
+      inherit (triton) version src;
+
+      requiredSystemFeatures = [ "cuda" ];
+
+      nativeBuildInputs = [
+        (python.withPackages (ps: [
+          ps.scipy
+          ps.torchWithCuda
+          ps.triton-cuda
+        ]))
+      ];
+
+      dontBuild = true;
+      nativeCheckInputs = [
+        pytestCheckHook
+        writableTmpDirAsHomeHook
+      ];
+
+      doCheck = true;
+
+      preCheck = ''
+        cd python/test/unit
+      '';
+      checkPhase = "pytestCheckPhase";
+
+      installPhase = "touch $out";
+    };
+
+    tests = {
+      # Ultimately, torch is our test suite:
+      inherit torchWithRocm;
+
+      # Test that _get_path_to_hip_runtime_dylib works when ROCm is available at runtime
+      rocm-libamdhip64-path =
+        runCommand "triton-rocm-libamdhip64-path-test"
+          {
+            buildInputs = [
+              triton
+              python
+              rocmPackages.clr
+            ];
+          }
+          ''
+            python -c "
+            import os
+            import triton
+            path = triton.backends.amd.driver._get_path_to_hip_runtime_dylib()
+            print(f'libamdhip64 path: {path}')
+            assert os.path.exists(path)
+            " && touch $out
+          '';
+
+      # Test as `nix run -f "<nixpkgs>" python3Packages.triton.tests.axpy-cuda`
+      # or, using `programs.nix-required-mounts`, as `nix build -f "<nixpkgs>" python3Packages.triton.tests.axpy-cuda.gpuCheck`
+      axpy-cuda =
+        cudaPackages.writeGpuTestPython
+          {
+            libraries = ps: [
+              ps.triton
+              ps.torch-no-triton
+            ];
+          }
+          ''
+            # Adopted from Philippe Tillet https://triton-lang.org/main/getting-started/tutorials/01-vector-add.html
+
+            import triton
+            import triton.language as tl
+            import torch
+            import os
+
+            @triton.jit
+            def axpy_kernel(n, a: tl.constexpr, x_ptr, y_ptr, out, BLOCK_SIZE: tl.constexpr):
+              pid = tl.program_id(axis=0)
+              block_start = pid * BLOCK_SIZE
+              offsets = block_start + tl.arange(0, BLOCK_SIZE)
+              mask = offsets < n
+              x = tl.load(x_ptr + offsets, mask=mask)
+              y = tl.load(y_ptr + offsets, mask=mask)
+              output = a * x + y
+              tl.store(out + offsets, output, mask=mask)
+
+            def axpy(a, x, y):
+              output = torch.empty_like(x)
+              assert x.is_cuda and y.is_cuda and output.is_cuda
+              n_elements = output.numel()
+
+              def grid(meta):
+                return (triton.cdiv(n_elements, meta['BLOCK_SIZE']), )
+
+              axpy_kernel[grid](n_elements, a, x, y, output, BLOCK_SIZE=1024)
+              return output
+
+            if __name__ == "__main__":
+              if os.environ.get("HOME", None) == "/homeless-shelter":
+                os.environ["HOME"] = os.environ.get("TMPDIR", "/tmp")
+              if "CC" not in os.environ:
+                os.environ["CC"] = "${lib.getExe' cudaPackages.backendStdenv.cc "cc"}"
+              torch.manual_seed(0)
+              size = 12345
+              x = torch.rand(size, device='cuda')
+              y = torch.rand(size, device='cuda')
+              output_torch = 3.14 * x + y
+              output_triton = axpy(3.14, x, y)
+              assert output_torch.sub(output_triton).abs().max().item() < 1e-6
+              print("Triton axpy: OK")
+          '';
+    };
   };
 
   meta = {
