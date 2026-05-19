From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: backport upstream simd_op_check_x86 zen4/zen5 fix
Date: Tue, 19 May 2026 13:46:50 +0000
Message-ID: <521633.c4488388877@nixpkgs.nixlore.dev>
In-Reply-To: <521633@nixpkgs.nixlore.dev>
References: <521633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521633#issuecomment-4488388877
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521633`
Commit: [`7513744a7a08b04768c153e16aace6e4e98a2e40`](https://github.com/NixOS/nixpkgs/commit/7513744a7a08b04768c153e16aace6e4e98a2e40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7513744a7a08b04768c153e16aace6e4e98a2e40..pull/521633/head))
Merge: [`444b71c0c862bff64ffe8f1b62bd4b41eb7bc23f`](https://github.com/NixOS/nixpkgs/commit/444b71c0c862bff64ffe8f1b62bd4b41eb7bc23f)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26096463599

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- halide
- halide.lib
- python313Packages.halide (python313Packages.halide.lib)
- python314Packages.halide (python314Packages.halide.lib)

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- halide
- halide.lib
- python313Packages.halide (python313Packages.halide.lib)
- python314Packages.halide (python314Packages.halide.lib)

---

Error logs: `aarch64-linux`

halide
<pre>[1977/3873] Linking CXX executable test/generator/nested_externs.generator
[1978/3873] Linking CXX executable test/generator/opencl_runtime.generator
[1979/3873] Linking CXX executable test/generator/output_assign.generator
[1980/3873] Linking CXX executable test/generator/pyramid.generator
[1981/3873] Linking CXX executable test/generator/rdom_input.generator
[1982/3873] Linking CXX executable test/generator/string_param.generator
[1983/3873] Linking CXX executable test/generator/templated.generator
[1984/3873] Linking CXX executable test/generator/shuffler.generator
[1985/3873] Building CXX object test/generator/CMakeFiles/msan.generator.dir/msan_generator.cpp.o
[1986/3873] Linking CXX executable test/generator/user_context.generator
[1987/3873] Linking CXX executable test/generator/tiled_blur.generator
[1988/3873] Generating acquire_release.runtime.o
FAILED: [code=255] test/generator/acquire_release.runtime.o /build/source/build/test/generator/acquire_release.runtime.o
cd /build/source/build/test/generator &amp;&amp; /build/source/build/tools/gengen -r acquire_release.runtime -o . -e object target=host
Unhandled exception: Error: For SVE/SVE2 support, target_vector_bits=&lt;size&gt; must be set in target.

[1989/3873] Linking CXX executable test/generator/user_context_insanity.generator
[1990/3873] Linking CXX executable test/generator/variable_num_threads.generator
[1991/3873] Building CXX object test/generator/CMakeFiles/memory_profiler_mandelbrot.generator.dir/memory_profiler_mandelbrot_generator.cpp.o
ninja: build stopped: subcommand failed.</pre>

python313Packages.halide
<pre>[1952/4122] Building CXX object test/generator/CMakeFiles/nested_externs.generator.dir/nested_externs_generator.cpp.o
[1953/4122] Building CXX object test/generator/CMakeFiles/opencl_runtime.generator.dir/opencl_runtime_generator.cpp.o
[1954/4122] Building CXX object test/generator/CMakeFiles/output_assign.generator.dir/output_assign_generator.cpp.o
[1955/4122] Building CXX object test/generator/CMakeFiles/metadata_tester.generator.dir/metadata_tester_generator.cpp.o
[1956/4122] Building CXX object test/generator/CMakeFiles/pyramid.generator.dir/pyramid_generator.cpp.o
[1957/4122] Building CXX object test/generator/CMakeFiles/rdom_input.generator.dir/rdom_input_generator.cpp.o
[1958/4122] Building CXX object test/generator/CMakeFiles/string_param.generator.dir/string_param_generator.cpp.o
[1959/4122] Building CXX object test/generator/CMakeFiles/shuffler.generator.dir/shuffler_generator.cpp.o
[1960/4122] Building CXX object test/generator/CMakeFiles/templated.generator.dir/templated_generator.cpp.o
[1961/4122] Building CXX object test/generator/CMakeFiles/user_context.generator.dir/user_context_generator.cpp.o
[1962/4122] Building CXX object test/generator/CMakeFiles/tiled_blur.generator.dir/tiled_blur_generator.cpp.o
[1963/4122] Generating app_aot_bilateral_grid.runtime.o
FAILED: [code=255] python_bindings/apps/app_aot_bilateral_grid.runtime.o /build/source/build/python_bindings/apps/app_aot_bilateral_grid.runtime.o
cd /build/source/build/python_bindings/apps &amp;&amp; /build/source/build/tools/gengen -r app_aot_bilateral_grid.runtime -o . -e object target=host
Unhandled exception: Error: For SVE/SVE2 support, target_vector_bits=&lt;size&gt; must be set in target.

[1964/4122] Linking CXX shared module python_bindings/src/halide/Release/halide/halide_.cpython-313-aarch64-linux-gnu.so
[1965/4122] Building CXX object test/generator/CMakeFiles/user_context_insanity.generator.dir/user_context_insanity_generator.cpp.o
[1966/4122] Building CXX object test/generator/CMakeFiles/variable_num_threads.generator.dir/variable_num_threads_generator.cpp.o
ninja: build stopped: subcommand failed.</pre>

python314Packages.halide
<pre>[1952/4122] Building CXX object test/generator/CMakeFiles/nested_externs.generator.dir/nested_externs_generator.cpp.o
[1953/4122] Building CXX object test/generator/CMakeFiles/opencl_runtime.generator.dir/opencl_runtime_generator.cpp.o
[1954/4122] Building CXX object test/generator/CMakeFiles/output_assign.generator.dir/output_assign_generator.cpp.o
[1955/4122] Building CXX object test/generator/CMakeFiles/metadata_tester.generator.dir/metadata_tester_generator.cpp.o
[1956/4122] Building CXX object test/generator/CMakeFiles/pyramid.generator.dir/pyramid_generator.cpp.o
[1957/4122] Building CXX object test/generator/CMakeFiles/rdom_input.generator.dir/rdom_input_generator.cpp.o
[1958/4122] Building CXX object test/generator/CMakeFiles/string_param.generator.dir/string_param_generator.cpp.o
[1959/4122] Building CXX object test/generator/CMakeFiles/shuffler.generator.dir/shuffler_generator.cpp.o
[1960/4122] Building CXX object test/generator/CMakeFiles/templated.generator.dir/templated_generator.cpp.o
[1961/4122] Building CXX object test/generator/CMakeFiles/user_context.generator.dir/user_context_generator.cpp.o
[1962/4122] Linking CXX shared module python_bindings/src/halide/Release/halide/halide_.cpython-314-aarch64-linux-gnu.so
[1963/4122] Generating app_aot_bilateral_grid.runtime.o
FAILED: [code=255] python_bindings/apps/app_aot_bilateral_grid.runtime.o /build/source/build/python_bindings/apps/app_aot_bilateral_grid.runtime.o
cd /build/source/build/python_bindings/apps &amp;&amp; /build/source/build/tools/gengen -r app_aot_bilateral_grid.runtime -o . -e object target=host
Unhandled exception: Error: For SVE/SVE2 support, target_vector_bits=&lt;size&gt; must be set in target.

[1964/4122] Building CXX object test/generator/CMakeFiles/tiled_blur.generator.dir/tiled_blur_generator.cpp.o
[1965/4122] Building CXX object test/generator/CMakeFiles/user_context_insanity.generator.dir/user_context_insanity_generator.cpp.o
[1966/4122] Building CXX object test/generator/CMakeFiles/variable_num_threads.generator.dir/variable_num_threads_generator.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
