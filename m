From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: fix AOTInductor packages needing an executable stack
Date: Sat, 31 Oct 2026 16:14:22 +0000
Message-ID: <581462.patch.ec0ce2b7aece@nixpkgs.nixlore.dev>
In-Reply-To: <581462@nixpkgs.nixlore.dev>
References: <581462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581462/commits/ec0ce2b7aecea90ec01b472045b4a95efce67644
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AOTInductor links the model constants in from generated assembly without a
.note.GNU-stack section. On x86_64, that makes the package's shared library
require an executable stack, which glibc 2.41+ refuses to dlopen, so
torch._inductor.aoti_load_package fails for every model compiled with the
default config:

  RuntimeError: Error in dlopen: .../<hash>.wrapper.so: cannot enable
  executable stack as shared object requires: Invalid argument

Vendor the fix from https://github.com/pytorch/pytorch/pull/202887, and add
passthru.tests.aotInductorCpu, which compiles a small model ahead of time and
loads it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 ...-mark-generated-assembly-noexecstack.patch | 186 ++++++++++++++++++
 .../python-modules/torch/source/default.nix   |   7 +
 .../python-modules/torch/tests/default.nix    |   8 +
 .../torch/tests/mk-aot-inductor-check.nix     |  63 ++++++
 4 files changed, 264 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch/source/aoti-mark-generated-assembly-noexecstack.patch
 create mode 100644 pkgs/development/python-modules/torch/tests/mk-aot-inductor-check.nix

diff --git a/pkgs/development/python-modules/torch/source/aoti-mark-generated-assembly-noexecstack.patch b/pkgs/development/python-modules/torch/source/aoti-mark-generated-assembly-noexecstack.patch
new file mode 100644
index 000000000000..dc4a3faa905d
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/aoti-mark-generated-assembly-noexecstack.patch
@@ -0,0 +1,186 @@
+From 2c957614f7d2216ec73226e95e1b16adb9864861 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 31 Oct 2026 08:12:31 -0700
+Subject: [PATCH] [AOTI] Mark generated assembly as not needing an executable
+ stack
+
+With the default `aot_inductor.use_consts_asm_build=True`, AOTI writes the
+model constants to a `weights.S` file. Hand-written assembly gets no
+`.note.GNU-stack` section unless it declares one, and on x86-64 GNU ld then
+assumes the object needs an executable stack. The linked `.so` gets a
+`PT_GNU_STACK` header with `RWE` flags, and glibc 2.41+ refuses to dlopen it:
+
+    RuntimeError: Error in dlopen: .../<hash>.wrapper.so: cannot enable
+    executable stack as shared object requires: Invalid argument
+
+So on x86-64 with glibc 2.41+, `aoti_load_package` fails for every model
+compiled with the default config. Older glibc silently made the stack
+executable instead.
+
+Add the `.note.GNU-stack` section to the assembly that AOTI generates on
+Linux: the asm constants (`weights.S`), the zero-size constants used with
+`use_consts_asm_build=False`, and the `.incbin` cubin object used with
+`embed_kernel_binary=True`. The per-cubin `ld -r -b binary` fallback already
+passes `-z noexecstack`, and so did the `ld`-based constants build before the
+asm build replaced it (#136924). macOS (Mach-O) and Windows are unaffected.
+
+Test Plan:
+
+```
+python test/inductor/test_aot_inductor.py -k test_so_does_not_need_executable_stack
+```
+
+The new test checks that every `.so` in the package has a non-executable
+`GNU_STACK` header, then loads and runs the package.
+
+Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
+---
+ test/inductor/test_aot_inductor.py | 57 ++++++++++++++++++++++++++++++
+ torch/_inductor/codecache.py       |  8 +++++
+ torch/_inductor/cpp_builder.py     | 10 ++++++
+ 3 files changed, 75 insertions(+)
+
+diff --git a/test/inductor/test_aot_inductor.py b/test/inductor/test_aot_inductor.py
+index 8211c163..fa122280 100644
+--- a/test/inductor/test_aot_inductor.py
++++ b/test/inductor/test_aot_inductor.py
+@@ -10572,6 +10572,63 @@ class AOTInductorTestsTemplate:
+                         for lib in torch_libs:
+                             self.assertTrue(lib not in line)
+ 
++    @unittest.skipIf(sys.platform != "linux", "PT_GNU_STACK is specific to ELF")
++    @common_utils.parametrize("use_consts_asm_build", [True, False])
++    @common_utils.parametrize("has_constants", [True, False])
++    def test_so_does_not_need_executable_stack(
++        self, use_consts_asm_build, has_constants
++    ):
++        # The constants (and, with embed_kernel_binary, the GPU kernels) are
++        # linked in from generated assembly. Without a .note.GNU-stack
++        # section, the linker may mark the .so as needing an executable stack,
++        # which glibc 2.41+ refuses to dlopen.
++        class Model(torch.nn.Module):
++            def __init__(self) -> None:
++                super().__init__()
++                self.linear = torch.nn.Linear(10, 10)
++
++            def forward(self, x):
++                return self.linear(x) if has_constants else x.sin() + 1
++
++        example_inputs = (torch.randn(10, 10, device=self.device),)
++        model = Model().to(self.device)
++        ep = torch.export.export(model, example_inputs)
++        package_path = torch._inductor.aoti_compile_and_package(
++            ep,
++            inductor_configs={
++                "aot_inductor.use_consts_asm_build": use_consts_asm_build,
++                "aot_inductor.embed_kernel_binary": True,
++            },
++        )
++
++        with tempfile.TemporaryDirectory() as tmpdir:
++            with zipfile.ZipFile(package_path, "r") as zf:
++                zf.extractall(tmpdir)
++
++            so_files = list(pathlib.Path(tmpdir).rglob("*.so"))
++            self.assertTrue(len(so_files) > 0)
++
++            for so_file in so_files:
++                result = subprocess.run(
++                    ["readelf", "-lW", str(so_file)],
++                    check=True,
++                    capture_output=True,
++                    text=True,
++                )
++                stack_headers = [
++                    line.split()
++                    for line in result.stdout.splitlines()
++                    if line.split()[:1] == ["GNU_STACK"]
++                ]
++                self.assertEqual(len(stack_headers), 1, result.stdout)
++                # Type, Offset, VirtAddr, PhysAddr, FileSiz, MemSiz, Flg, Align;
++                # Flg may contain spaces, e.g. "R E".
++                flags = "".join(stack_headers[0][6:-1])
++                self.assertNotIn("E", flags, f"{so_file}:\n{result.stdout}")
++
++        compiled = torch._inductor.aoti_load_package(package_path)
++        self.assertEqual(compiled(*example_inputs), model(*example_inputs))
++
+     def test_unbounded_expr_substitutions(self):
+         class Model(torch.nn.Module):
+             def forward(self, x, y, a, b):
+diff --git a/torch/_inductor/codecache.py b/torch/_inductor/codecache.py
+index 8aa005fc..d4a2354a 100644
+--- a/torch/_inductor/codecache.py
++++ b/torch/_inductor/codecache.py
+@@ -84,6 +84,7 @@ from torch._inductor.cpp_builder import (
+     get_cpp_compiler,
+     get_ld_and_objcopy,
+     get_name_and_dir_from_output_file_path,
++    GNU_STACK_NOTE_ASM,
+     normalize_path_separator,
+     run_asm_build_object,
+ )
+@@ -2868,11 +2869,16 @@ class AotCodeCompiler:
+                 else:
+                     section_attr = '.lrodata, "a"'
+                 symbol_prefix = ""
++                # Without this, the .so may need an executable stack, which
++                # glibc 2.41+ refuses to dlopen.
++                asm_epilogue = GNU_STACK_NOTE_ASM
+             elif platform == "darwin":
+                 section_attr = "__DATA,__data"
+                 symbol_prefix = "_"
++                asm_epilogue = ""
+             elif platform == "win32":
+                 symbol_prefix = ""
++                asm_epilogue = ""
+                 # ASM build is not supported on Windows, force use CPP build.
+                 use_asm_build = False
+             else:
+@@ -2908,6 +2914,7 @@ class AotCodeCompiler:
+                     consts_asm += f"\t.space {len(consts) - 8}\n"
+                 consts_asm += f".globl\t{symbol_prefix}_binary_constants_bin_end\n"
+                 consts_asm += f"{symbol_prefix}_binary_constants_bin_end:\n"
++                consts_asm += asm_epilogue
+                 return consts_asm, "weights.S"
+ 
+             # Use c++ to convert consts to object file can support more compilers, such as msvc and icx.
+@@ -2978,6 +2985,7 @@ end
+                     asm_code += f"{symbol_prefix}_binary_constants_bin_start:\n"
+                     asm_code += f".globl\t{symbol_prefix}_binary_constants_bin_end\n"
+                     asm_code += f"{symbol_prefix}_binary_constants_bin_end:\n"
++                    asm_code += asm_epilogue
+                     asm_ext = "S"
+                 return asm_code, asm_ext
+ 
+diff --git a/torch/_inductor/cpp_builder.py b/torch/_inductor/cpp_builder.py
+index 87c4fe99..63aad31b 100644
+--- a/torch/_inductor/cpp_builder.py
++++ b/torch/_inductor/cpp_builder.py
+@@ -527,6 +527,14 @@ def convert_cubin_to_obj(
+     return obj_file
+ 
+ 
++# Hand-written assembly has no .note.GNU-stack section unless it declares one.
++# Without it, GNU ld assumes on some targets (e.g. x86-64) that the object needs
++# an executable stack, and marks the whole shared library as needing one
++# (PT_GNU_STACK with PF_X). glibc 2.41+ refuses to dlopen such a library, so
++# every .S file that gets linked into an AOTI .so on Linux must end with this.
++GNU_STACK_NOTE_ASM = '\t.section\t.note.GNU-stack,"",@progbits\n'
++
++
+ def batch_convert_cubins_to_obj(
+     cubins: list[tuple[str, str]],
+     output_dir: str,
+@@ -567,6 +575,8 @@ def batch_convert_cubins_to_obj(
+                 f".set __{kernel_name}_size, "
+                 f"__{kernel_name}_end - __{kernel_name}_start\n"
+             )
++        if _IS_LINUX:
++            f.write(GNU_STACK_NOTE_ASM)
+ 
+     subprocess.run(
+         _compiler_command(cpp_compiler, "-c", asm_path, "-o", obj_path),
+-- 
+2.43.0
+
diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index cf054210a34b..2efb53a25e50 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -324,6 +324,13 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
   patches = [
     ./clang19-template-warning.patch
+
+    # AOTInductor links the model constants in from generated assembly that lacks a
+    # .note.GNU-stack section, so on x86_64 the .so needs an executable stack, and glibc
+    # 2.41+ refuses to dlopen it. Upstream PR (unmerged):
+    # https://github.com/pytorch/pytorch/pull/202887
+    # Rebased onto v2.15.0; only the line offsets differ from the upstream commit.
+    ./aoti-mark-generated-assembly-noexecstack.patch
   ]
   ++ lib.optionals cudaSupport [
     ./fix-cmake-cuda-toolkit.patch
diff --git a/pkgs/development/python-modules/torch/tests/default.nix b/pkgs/development/python-modules/torch/tests/default.nix
index e3a752e2778d..78bf9d6296c9 100644
--- a/pkgs/development/python-modules/torch/tests/default.nix
+++ b/pkgs/development/python-modules/torch/tests/default.nix
@@ -54,6 +54,11 @@ let
       ps.torch
     ];
   };
+
+  tester-aotInductorCpu = callPackage ./mk-aot-inductor-check.nix {
+    feature = null;
+    libraries = ps: [ ps.torch ];
+  };
 in
 {
   inherit tester-compileCpu;
@@ -66,6 +71,9 @@ in
 
   cpp-extension = callPackage ./cpp-extension.nix { };
 
+  inherit tester-aotInductorCpu;
+  aotInductorCpu = tester-aotInductorCpu.gpuCheck;
+
   mnist-example = callPackage ./mnist-example { };
 
   # Core packages from the torch ecosystem
diff --git a/pkgs/development/python-modules/torch/tests/mk-aot-inductor-check.nix b/pkgs/development/python-modules/torch/tests/mk-aot-inductor-check.nix
new file mode 100644
index 000000000000..151dac42d4a6
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/mk-aot-inductor-check.nix
@@ -0,0 +1,63 @@
+{
+  cudaPackages,
+  feature ? null,
+  lib,
+  libraries,
+  name ? if feature == null then "torch-aot-inductor-cpu" else "torch-aot-inductor-${feature}",
+  stdenv,
+  writableTmpDirAsHomeHook,
+}:
+let
+  device = if feature == null then "cpu" else "cuda";
+in
+cudaPackages.writeGpuTestPython
+  {
+    inherit name feature libraries;
+
+    gpuCheckArgs.nativeBuildInputs = [
+      # torch._inductor.exc.InductorError: PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
+      writableTmpDirAsHomeHook
+    ];
+    makeWrapperArgs = [
+      "--suffix"
+      "PATH"
+      ":"
+      "${lib.getBin stdenv.cc}/bin"
+    ]
+    # Inductor compiles its generated C++ with `-g1`, which makes clang spawn `dsymutil`.
+    # The bintools wrapper does not re-export it, so take it from the unwrapped cctools.
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "--suffix"
+      "PATH"
+      ":"
+      "${lib.getBin stdenv.cc.bintools.bintools}/bin"
+    ];
+  }
+  ''
+    import os
+    import tempfile
+
+    import torch
+
+
+    class Model(torch.nn.Module):
+        def __init__(self):
+            super().__init__()
+            self.linear = torch.nn.Linear(16, 16)
+
+        def forward(self, x):
+            return torch.relu(self.linear(x))
+
+
+    model = Model().to("${device}").eval()
+    x = torch.randn(8, 16, device="${device}")
+    exported = torch.export.export(model, (x,))
+
+    # Compile ahead of time into a package with a shared library, then dlopen it.
+    package_path = torch._inductor.aoti_compile_and_package(
+        exported, package_path=os.path.join(tempfile.mkdtemp(), "model.pt2")
+    )
+    compiled = torch._inductor.aoti_load_package(package_path)
+    torch.testing.assert_close(compiled(x), model(x))
+    print("AOTInductor package matches eager")
+  ''
