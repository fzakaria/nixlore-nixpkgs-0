From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.warp-lang: replace patch with substituteInPlace
Date: Sun, 16 Nov 2025 11:19:21 +0000
Message-ID: <462195.patch.efb24d6f60fb@nixpkgs.nixlore.dev>
In-Reply-To: <462195@nixpkgs.nixlore.dev>
References: <462195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462195/commits/efb24d6f60fb22fc0deb37c10353e98466ac4c0e
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/warp-lang/clang-libs.patch |  15 --
 .../python-modules/warp-lang/clang-path.patch |  28 ----
 .../python-modules/warp-lang/cxx11-abi.patch  |  25 ---
 .../warp-lang/darwin-libcxx.patch             |  12 --
 .../python-modules/warp-lang/default.nix      | 151 +++++++++---------
 .../warp-lang/dynamic-link.patch              |  46 ++++++
 .../python-modules/warp-lang/llvm-libs.patch  |  46 ------
 7 files changed, 123 insertions(+), 200 deletions(-)
 delete mode 100644 pkgs/development/python-modules/warp-lang/clang-libs.patch
 delete mode 100644 pkgs/development/python-modules/warp-lang/clang-path.patch
 delete mode 100644 pkgs/development/python-modules/warp-lang/cxx11-abi.patch
 delete mode 100644 pkgs/development/python-modules/warp-lang/darwin-libcxx.patch
 create mode 100644 pkgs/development/python-modules/warp-lang/dynamic-link.patch
 delete mode 100644 pkgs/development/python-modules/warp-lang/llvm-libs.patch

diff --git a/pkgs/development/python-modules/warp-lang/clang-libs.patch b/pkgs/development/python-modules/warp-lang/clang-libs.patch
deleted file mode 100644
index 3c8a5b87a0b8..000000000000
--- a/pkgs/development/python-modules/warp-lang/clang-libs.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/warp/build_dll.py b/warp/build_dll.py
-index 2218ff13..3fcf5796 100644
---- a/warp/build_dll.py
-+++ b/warp/build_dll.py
-@@ -404,8 +404,8 @@ def build_dll_for_arch(args, dll_path, cpp_paths, cu_path, arch, libs: Optional[
-         cuda_compiler = "clang++" if getattr(args, "clang_build_toolchain", False) else "nvcc"
-         cpp_compiler = "clang++" if getattr(args, "clang_build_toolchain", False) else "g++"
- 
--        cpp_includes = f' -I"{warp_home_path.parent}/external/llvm-project/out/install/{mode}-{arch}/include"'
--        cpp_includes += f' -I"{warp_home_path.parent}/_build/host-deps/llvm-project/release-{arch}/include"'
-+        cpp_includes = ' -I"@LLVM_DEV@/include"'
-+        cpp_includes += ' -I"@LIBCLANG_DEV@/include"'
-         cuda_includes = f' -I"{cuda_home}/include"' if cu_path else ""
-         includes = cpp_includes + cuda_includes
-
diff --git a/pkgs/development/python-modules/warp-lang/clang-path.patch b/pkgs/development/python-modules/warp-lang/clang-path.patch
deleted file mode 100644
index ad87f9b3ab15..000000000000
--- a/pkgs/development/python-modules/warp-lang/clang-path.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/warp/build_dll.py b/warp/build_dll.py
-index 11d2a898..33fb2a76 100644
---- a/warp/build_dll.py
-+++ b/warp/build_dll.py
-@@ -636,8 +636,8 @@ def build_dll_for_arch(args, dll_path, cpp_paths, cu_path, arch, libs: list[str]
- 
-     else:
-         # Unix compilation
--        cuda_compiler = "clang++" if getattr(args, "clang_build_toolchain", False) else "nvcc"
--        cpp_compiler = "clang++" if getattr(args, "clang_build_toolchain", False) else "g++"
-+        cuda_compiler = "@CLANG@" if getattr(args, "clang_build_toolchain", False) else "nvcc"
-+        cpp_compiler = "@CLANG@" if getattr(args, "clang_build_toolchain", False) else "g++"
- 
-         cpp_includes = f' -I"{warp_home_path.parent}/external/llvm-project/out/install/{mode}-{arch}/include"'
-         cpp_includes += f' -I"{warp_home_path.parent}/_build/host-deps/llvm-project/release-{arch}/include"'
-@@ -687,9 +687,9 @@ def build_dll_for_arch(args, dll_path, cpp_paths, cu_path, arch, libs: list[str]
-             else:
-                 # Use Clang compiler
-                 if mode == "debug":
--                    cuda_cmd = f'clang++ -Werror -Wuninitialized -Wno-unknown-cuda-version {" ".join(clang_opts)} -g -O0 -fPIC -fvisibility=hidden -D_DEBUG -D_ITERATOR_DEBUG_LEVEL=0 -DWP_ENABLE_CUDA=1 -I"{native_dir}" -D{mathdx_enabled} {libmathdx_includes} -o "{cu_out}" -c "{cu_path}"'
-+                    cuda_cmd = f'@CLANG@ -Werror -Wuninitialized -Wno-unknown-cuda-version {" ".join(clang_opts)} -g -O0 -fPIC -fvisibility=hidden -D_DEBUG -D_ITERATOR_DEBUG_LEVEL=0 -DWP_ENABLE_CUDA=1 -I"{native_dir}" -D{mathdx_enabled} {libmathdx_includes} -o "{cu_out}" -c "{cu_path}"'
-                 elif mode == "release":
--                    cuda_cmd = f'clang++ -Werror -Wuninitialized -Wno-unknown-cuda-version {" ".join(clang_opts)} -O3 -fPIC -fvisibility=hidden -DNDEBUG -DWP_ENABLE_CUDA=1 -I"{native_dir}" -D{mathdx_enabled} {libmathdx_includes} -o "{cu_out}" -c "{cu_path}"'
-+                    cuda_cmd = f'@CLANG@ -Werror -Wuninitialized -Wno-unknown-cuda-version {" ".join(clang_opts)} -O3 -fPIC -fvisibility=hidden -DNDEBUG -DWP_ENABLE_CUDA=1 -I"{native_dir}" -D{mathdx_enabled} {libmathdx_includes} -o "{cu_out}" -c "{cu_path}"'
- 
-             with ScopedTimer("build_cuda", active=args.verbose):
-                 run_cmd(cuda_cmd)
-
diff --git a/pkgs/development/python-modules/warp-lang/cxx11-abi.patch b/pkgs/development/python-modules/warp-lang/cxx11-abi.patch
deleted file mode 100644
index dab0fca570a3..000000000000
--- a/pkgs/development/python-modules/warp-lang/cxx11-abi.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/build_llvm.py b/build_llvm.py
-index aee0a9f1..5e1c3557 100644
---- a/build_llvm.py
-+++ b/build_llvm.py
-@@ -171,7 +171,6 @@ def build_llvm_clang_from_source_for_arch(args, arch: str, llvm_source: str) ->
-         "-D", "LLVM_INCLUDE_TESTS=FALSE",
-         "-D", "LLVM_INCLUDE_TOOLS=TRUE",  # Needed by Clang
-         "-D", "LLVM_INCLUDE_UTILS=FALSE",
--        "-D", f"CMAKE_CXX_FLAGS=-D_GLIBCXX_USE_CXX11_ABI=0 {abi_version}",  # The pre-C++11 ABI is still the default on the CentOS 7 toolchain
-         "-D", f"CMAKE_INSTALL_PREFIX={install_path}",
-         "-D", f"LLVM_HOST_TRIPLE={host_triple}",
-         "-D", f"CMAKE_OSX_ARCHITECTURES={osx_architectures}",
-diff --git a/warp/build_dll.py b/warp/build_dll.py
-index 2218ff13..2354f69f 100644
---- a/warp/build_dll.py
-+++ b/warp/build_dll.py
-@@ -417,7 +417,7 @@ def build_dll_for_arch(args, dll_path, cpp_paths, cu_path, arch, libs: Optional[
-             else:
-                 version = ""
- 
--        cpp_flags = f'-Werror -Wuninitialized {version} --std=c++17 -fno-rtti -D{cuda_enabled} -D{mathdx_enabled} -D{cuda_compat_enabled} -fPIC -fvisibility=hidden -D_GLIBCXX_USE_CXX11_ABI=0 -I"{native_dir}" {includes} '
-+        cpp_flags = f'-Werror -Wuninitialized {version} --std=c++17 -fno-rtti -D{cuda_enabled} -D{mathdx_enabled} -D{cuda_compat_enabled} -fPIC -fvisibility=hidden -I"{native_dir}" {includes} '
- 
-         if mode == "debug":
-             cpp_flags += "-O0 -g -D_DEBUG -DWP_ENABLE_DEBUG=1 -fkeep-inline-functions"
diff --git a/pkgs/development/python-modules/warp-lang/darwin-libcxx.patch b/pkgs/development/python-modules/warp-lang/darwin-libcxx.patch
deleted file mode 100644
index 8b1cb03afea0..000000000000
--- a/pkgs/development/python-modules/warp-lang/darwin-libcxx.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/warp/build_dll.py b/warp/build_dll.py
-index 2218ff13..53786017 100644
---- a/warp/build_dll.py
-+++ b/warp/build_dll.py
-@@ -441,6 +442,7 @@ def build_dll_for_arch(args, dll_path, cpp_paths, cu_path, arch, libs: Optional[
-                 build_cmd = f'{cpp_compiler} {cpp_flags} -c "{cpp_path}" -o "{cpp_out}"'
-                 run_cmd(build_cmd)
- 
-+        ld_inputs.append('-L"@LIBCXX_LIB@/lib" -lc++')
-         if cu_path:
-             cu_out = cu_path + ".o"
- 
diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index 414d62197ace..d9508405a02c 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -62,91 +62,94 @@ buildPythonPackage {
     hash = "sha256-Atp3WyxQ7GYwWLmQIUgoPULyVlNjduh4/9CBixNWFwc=";
   };
 
-  patches = [
-    ./cxx11-abi.patch
-  ]
-  ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
-    (replaceVars ./darwin-libcxx.patch {
-      LIBCXX_LIB = llvmPackages.libcxx;
-    })
+  patches =
+    lib.optionals effectiveStdenv.hostPlatform.isDarwin [
+      ./darwin-single-target.patch
+    ]
+    ++ lib.optionals standaloneSupport [
+      (replaceVars ./dynamic-link.patch {
+        LLVM_LIB = llvmPackages.llvm.lib;
+        LIBCLANG_LIB = llvmPackages.libclang.lib;
+      })
+    ];
 
-    ./darwin-single-target.patch
-  ]
-  ++ lib.optionals (effectiveStdenv.cc.isClang || standaloneSupport) [
-    (replaceVars ./clang-path.patch {
-      CLANG = "${effectiveStdenv.cc}/bin/cc";
-    })
+  postPatch = ''
+    nixLog "patching $PWD/build_llvm.py to remove pre-C++11 ABI flag"
+    substituteInPlace "$PWD/build_llvm.py" \
+      --replace-fail \
+        '"-D", f"CMAKE_CXX_FLAGS=-D_GLIBCXX_USE_CXX11_ABI=0 {abi_version}",  # The pre-C++11 ABI is still the default on the CentOS 7 toolchain' \
+        ""
 
-    (replaceVars ./clang-libs.patch {
-      LLVM_DEV = llvmPackages.llvm.dev;
-      LIBCLANG_DEV = llvmPackages.libclang.dev;
-    })
-  ]
-  ++ lib.optionals standaloneSupport [
-    (replaceVars ./llvm-libs.patch {
-      LLVM_LIB = llvmPackages.llvm.lib;
-      LIBCLANG_LIB = llvmPackages.libclang.lib;
-    })
-  ];
+    substituteInPlace "$PWD/warp/build_dll.py" \
+      --replace-fail " -D_GLIBCXX_USE_CXX11_ABI=0" ""
+  ''
+  + lib.optionalString effectiveStdenv.hostPlatform.isDarwin (
+    ''
+      nixLog "patching $PWD/warp/build_dll.py to link against libc++"
+      substituteInPlace "$PWD/warp/build_dll.py" \
+        --replace-fail 'ld_inputs = []' "ld_inputs = ['-L\"${llvmPackages.libcxx}/lib\" -lc++']"
+    ''
+    # AssertionError: 0.4082476496696472 != 0.40824246406555176 within 5 places
+    + ''
+      nixLog "patching $PWD/warp/tests/test_fem.py to disable broken tests on darwin"
+      substituteInPlace "$PWD/warp/tests/test_codegen.py" \
+        --replace-fail 'places=5' 'places=4'
+    ''
+  )
+  + lib.optionalString effectiveStdenv.cc.isClang ''
+    substituteInPlace "$PWD/warp/build_dll.py" \
+      --replace-fail "clang++" "${effectiveStdenv.cc}/bin/cc"
+  ''
+  + lib.optionalString standaloneSupport ''
+    substituteInPlace "$PWD/warp/build_dll.py" \
+      --replace-fail \
+        '-I"{warp_home_path.parent}/external/llvm-project/out/install/{mode}-{arch}/include"' \
+        '-I"${llvmPackages.llvm.dev}/include"' \
+      --replace-fail \
+        '-I"{warp_home_path.parent}/_build/host-deps/llvm-project/release-{arch}/include"' \
+        '-I"${llvmPackages.libclang.dev}/include"' \
 
-  postPatch =
-    # Patch build_dll.py to use our gencode flags rather than NVIDIA's very broad defaults.
-    lib.optionalString cudaSupport ''
+  ''
+  # Patch build_dll.py to use our gencode flags rather than NVIDIA's very broad defaults.
+  + lib.optionalString cudaSupport (
+    let
+      gencodeOpts = lib.concatMapStringsSep ", " (
+        gencodeString: ''"${gencodeString}"''
+      ) cudaPackages.flags.gencode;
+
+      clangArchFlags = lib.concatMapStringsSep ", " (
+        realArch: ''"--cuda-gpu-arch=${realArch}"''
+      ) cudaPackages.flags.realArches;
+    in
+    ''
       nixLog "patching $PWD/warp/build_dll.py to use our gencode flags"
       substituteInPlace "$PWD/warp/build_dll.py" \
-        --replace-fail \
-          '*gencode_opts,' \
-          '${
-            lib.concatMapStringsSep ", " (gencodeString: ''"${gencodeString}"'') cudaPackages.flags.gencode
-          },' \
-        --replace-fail \
-          '*clang_arch_flags,' \
-          '${
-            lib.concatMapStringsSep ", " (
-              realArch: ''"--cuda-gpu-arch=${realArch}"''
-            ) cudaPackages.flags.realArches
-          },'
+        --replace-fail '*gencode_opts,' '${gencodeOpts},' \
+        --replace-fail '*clang_arch_flags,' '${clangArchFlags},'
     ''
     # Patch build_dll.py to use dynamic libraries rather than static ones.
     # NOTE: We do not patch the `nvptxcompiler_static` path because it is not available as a dynamic library.
-    + lib.optionalString cudaSupport ''
+    + ''
       nixLog "patching $PWD/warp/build_dll.py to use dynamic libraries"
       substituteInPlace "$PWD/warp/build_dll.py" \
-        --replace-fail \
-          '-lcudart_static' \
-          '-lcudart' \
-        --replace-fail \
-          '-lnvrtc_static' \
-          '-lnvrtc' \
-        --replace-fail \
-          '-lnvrtc-builtins_static' \
-          '-lnvrtc-builtins' \
-        --replace-fail \
-          '-lnvJitLink_static' \
-          '-lnvJitLink' \
-        --replace-fail \
-          '-lmathdx_static' \
-          '-lmathdx'
+        --replace-fail '-lcudart_static' '-lcudart' \
+        --replace-fail '-lnvrtc_static' '-lnvrtc' \
+        --replace-fail '-lnvrtc-builtins_static' '-lnvrtc-builtins' \
+        --replace-fail '-lnvJitLink_static' '-lnvJitLink' \
+        --replace-fail '-lmathdx_static' '-lmathdx'
     ''
-    # AssertionError: 0.4082476496696472 != 0.40824246406555176 within 5 places
-    + lib.optionalString effectiveStdenv.hostPlatform.isDarwin ''
-      nixLog "patching $PWD/warp/tests/test_fem.py to disable broken tests on darwin"
-      substituteInPlace "$PWD/warp/tests/test_codegen.py" \
-        --replace-fail \
-          'places=5' \
-          'places=4'
-    ''
-    # These tests fail on CPU and CUDA.
-    + ''
-      nixLog "patching $PWD/warp/tests/test_reload.py to disable broken tests"
-      substituteInPlace "$PWD/warp/tests/test_reload.py" \
-        --replace-fail \
-          'add_function_test(TestReload, "test_reload", test_reload, devices=devices)' \
-          "" \
-        --replace-fail \
-          'add_function_test(TestReload, "test_reload_references", test_reload_references, devices=get_test_devices("basic"))' \
-          ""
-    '';
+  )
+  # These tests fail on CPU and CUDA.
+  + ''
+    nixLog "patching $PWD/warp/tests/test_reload.py to disable broken tests"
+    substituteInPlace "$PWD/warp/tests/test_reload.py" \
+      --replace-fail \
+        'add_function_test(TestReload, "test_reload", test_reload, devices=devices)' \
+        "" \
+      --replace-fail \
+        'add_function_test(TestReload, "test_reload_references", test_reload_references, devices=get_test_devices("basic"))' \
+        ""
+  '';
 
   build-system = [
     setuptools
diff --git a/pkgs/development/python-modules/warp-lang/dynamic-link.patch b/pkgs/development/python-modules/warp-lang/dynamic-link.patch
new file mode 100644
index 000000000000..60c967004001
--- /dev/null
+++ b/pkgs/development/python-modules/warp-lang/dynamic-link.patch
@@ -0,0 +1,46 @@
+diff --git a/build_llvm.py b/build_llvm.py
+index aee0a9f1..20cfe8f3 100644
+--- a/build_llvm.py
++++ b/build_llvm.py
+@@ -350,33 +350,23 @@ def build_warp_clang_for_arch(args, lib_name: str, arch: str) -> None:
+ 
+         clang_dll_path = os.path.join(build_path, f"bin/{lib_name}")
+ 
+-        if args.build_llvm:
+-            # obtain Clang and LLVM libraries from the local build
+-            install_path = os.path.join(llvm_install_path, f"{args.mode}-{arch}")
+-            libpath = os.path.join(install_path, "lib")
+-        else:
+-            # obtain Clang and LLVM libraries from packman
+-            fetch_prebuilt_libraries(arch)
+-            libpath = os.path.join(base_path, f"_build/host-deps/llvm-project/release-{arch}/lib")
+-
+-        libs = []
+-
+-        for _, _, libraries in os.walk(libpath):
+-            libs.extend(libraries)
+-            break  # just the top level contains library files
++        libs = ["LLVM", "clang-cpp"]
++        install_paths = ["@LLVM_LIB@", "@LIBCLANG_LIB@"]
++        libpaths = [os.path.join(install_path, "lib") for install_path in install_paths]
+ 
+         if os.name == "nt":
+             libs.append("Version.lib")
+             libs.append("Ws2_32.lib")
+-            libs.append(f'/LIBPATH:"{libpath}"')
++            libs.extend(f'/LIBPATH:"{libpath}"' for libpath in libpaths)
+         else:
+-            libs = [f"-l{lib[3:-2]}" for lib in libs if os.path.splitext(lib)[1] == ".a"]
++            libs = [f"-l{lib}" for lib in libs]
+             if sys.platform == "darwin":
+                 libs += libs  # prevents unresolved symbols due to link order
+             else:
+                 libs.insert(0, "-Wl,--start-group")
+                 libs.append("-Wl,--end-group")
+-            libs.append(f"-L{libpath}")
++            libs.extend(f"-L{libpath}" for libpath in libpaths)
++            libs.append("-lz")
+             libs.append("-lpthread")
+             libs.append("-ldl")
+             if sys.platform != "darwin":
+
diff --git a/pkgs/development/python-modules/warp-lang/llvm-libs.patch b/pkgs/development/python-modules/warp-lang/llvm-libs.patch
deleted file mode 100644
index 60c967004001..000000000000
--- a/pkgs/development/python-modules/warp-lang/llvm-libs.patch
+++ /dev/null
@@ -1,46 +0,0 @@
-diff --git a/build_llvm.py b/build_llvm.py
-index aee0a9f1..20cfe8f3 100644
---- a/build_llvm.py
-+++ b/build_llvm.py
-@@ -350,33 +350,23 @@ def build_warp_clang_for_arch(args, lib_name: str, arch: str) -> None:
- 
-         clang_dll_path = os.path.join(build_path, f"bin/{lib_name}")
- 
--        if args.build_llvm:
--            # obtain Clang and LLVM libraries from the local build
--            install_path = os.path.join(llvm_install_path, f"{args.mode}-{arch}")
--            libpath = os.path.join(install_path, "lib")
--        else:
--            # obtain Clang and LLVM libraries from packman
--            fetch_prebuilt_libraries(arch)
--            libpath = os.path.join(base_path, f"_build/host-deps/llvm-project/release-{arch}/lib")
--
--        libs = []
--
--        for _, _, libraries in os.walk(libpath):
--            libs.extend(libraries)
--            break  # just the top level contains library files
-+        libs = ["LLVM", "clang-cpp"]
-+        install_paths = ["@LLVM_LIB@", "@LIBCLANG_LIB@"]
-+        libpaths = [os.path.join(install_path, "lib") for install_path in install_paths]
- 
-         if os.name == "nt":
-             libs.append("Version.lib")
-             libs.append("Ws2_32.lib")
--            libs.append(f'/LIBPATH:"{libpath}"')
-+            libs.extend(f'/LIBPATH:"{libpath}"' for libpath in libpaths)
-         else:
--            libs = [f"-l{lib[3:-2]}" for lib in libs if os.path.splitext(lib)[1] == ".a"]
-+            libs = [f"-l{lib}" for lib in libs]
-             if sys.platform == "darwin":
-                 libs += libs  # prevents unresolved symbols due to link order
-             else:
-                 libs.insert(0, "-Wl,--start-group")
-                 libs.append("-Wl,--end-group")
--            libs.append(f"-L{libpath}")
-+            libs.extend(f"-L{libpath}" for libpath in libpaths)
-+            libs.append("-lz")
-             libs.append("-lpthread")
-             libs.append("-ldl")
-             if sys.platform != "darwin":
-
