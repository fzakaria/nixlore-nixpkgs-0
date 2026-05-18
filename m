From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: backport upstream simd_op_check_x86 zen4/zen5 fix
Date: Mon, 18 May 2026 17:46:34 +0000
Message-ID: <521633.c4480311714@nixpkgs.nixlore.dev>
In-Reply-To: <521633@nixpkgs.nixlore.dev>
References: <521633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521633#issuecomment-4480311714
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521633`
Commit: [`9bec61197f5611443ebff5288896d5c094a9fb2f`](https://github.com/NixOS/nixpkgs/commit/9bec61197f5611443ebff5288896d5c094a9fb2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9bec61197f5611443ebff5288896d5c094a9fb2f..pull/521633/head))
Merge: [`1e32dcc1b393ca2594d7b16fb70674eafa52e4fa`](https://github.com/NixOS/nixpkgs/commit/1e32dcc1b393ca2594d7b16fb70674eafa52e4fa)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26046019176

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- halide
- halide.lib
- python313Packages.halide (python313Packages.halide.lib)
- python314Packages.halide (python314Packages.halide.lib)

---

Error logs: `x86_64-linux`

halide
<pre>	639 - generator_aot_output_assign (ILLEGAL)             generator
	641 - generator_aot_pyramid (ILLEGAL)                   generator multithreaded
	647 - generator_aot_shuffler (ILLEGAL)                  generator
	649 - generator_aot_templated (ILLEGAL)                 generator
	651 - generator_aot_tiled_blur (ILLEGAL)                generator
	666 - tutorial_lesson_02_input_image (ILLEGAL)          tutorial
	668 - tutorial_lesson_04_debugging_2 (ILLEGAL)          multithreaded tutorial
	669 - tutorial_lesson_05_scheduling_1 (ILLEGAL)         multithreaded tutorial
	671 - tutorial_lesson_07_multi_stage_pipelines (ILLEGAL) tutorial
	672 - tutorial_lesson_08_scheduling_2 (ILLEGAL)         multithreaded tutorial
	673 - tutorial_lesson_09_update_definitions (ILLEGAL)   multithreaded tutorial
	675 - tutorial_lesson_10_aot_compilation_run (ILLEGAL)  multithreaded tutorial
	677 - tutorial_lesson_12_using_the_gpu (ILLEGAL)        multithreaded tutorial
	678 - tutorial_lesson_13_tuples (ILLEGAL)               tutorial
	684 - tutorial_lesson_18_parallel_associative_reductions (ILLEGAL) multithreaded tutorial
	685 - tutorial_lesson_19_wrapper_funcs (ILLEGAL)        tutorial
	688 - tutorial_lesson_22_jit_performance (ILLEGAL)      tutorial
	689 - tutorial_lesson_23_serialization (ILLEGAL)        tutorial
	690 - tutorial_lesson_24_async (ILLEGAL)                tutorial
Errors while running CTest</pre>

python313Packages.halide
<pre>	704 - python_tutorial_lesson_08_scheduling_2 (ILLEGAL)  python
	705 - python_tutorial_lesson_09_update_definitions (ILLEGAL) python
	707 - python_tutorial_lesson_10_aot_compilation_run (ILLEGAL) python
	709 - python_tutorial_lesson_12_using_the_gpu (ILLEGAL) python
	710 - python_tutorial_lesson_13_tuples (ILLEGAL)        python
	714 - tutorial_lesson_02_input_image (ILLEGAL)          tutorial
	716 - tutorial_lesson_04_debugging_2 (ILLEGAL)          multithreaded tutorial
	717 - tutorial_lesson_05_scheduling_1 (ILLEGAL)         multithreaded tutorial
	719 - tutorial_lesson_07_multi_stage_pipelines (ILLEGAL) tutorial
	720 - tutorial_lesson_08_scheduling_2 (ILLEGAL)         multithreaded tutorial
	721 - tutorial_lesson_09_update_definitions (ILLEGAL)   multithreaded tutorial
	723 - tutorial_lesson_10_aot_compilation_run (ILLEGAL)  multithreaded tutorial
	725 - tutorial_lesson_12_using_the_gpu (ILLEGAL)        multithreaded tutorial
	726 - tutorial_lesson_13_tuples (ILLEGAL)               tutorial
	732 - tutorial_lesson_18_parallel_associative_reductions (ILLEGAL) multithreaded tutorial
	733 - tutorial_lesson_19_wrapper_funcs (ILLEGAL)        tutorial
	736 - tutorial_lesson_22_jit_performance (ILLEGAL)      tutorial
	737 - tutorial_lesson_23_serialization (ILLEGAL)        tutorial
	738 - tutorial_lesson_24_async (ILLEGAL)                tutorial
Errors while running CTest</pre>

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
[1981/3873] Linking CXX executable test/generator/string_param.generator
[1982/3873] Linking CXX executable test/generator/rdom_input.generator
[1983/3873] Linking CXX executable test/generator/shuffler.generator
[1984/3873] Linking CXX executable test/generator/templated.generator
[1985/3873] Linking CXX executable test/generator/tiled_blur.generator
[1986/3873] Building CXX object test/generator/CMakeFiles/msan.generator.dir/msan_generator.cpp.o
[1987/3873] Linking CXX executable test/generator/user_context.generator
[1988/3873] Generating acquire_release.runtime.o
FAILED: [code=255] test/generator/acquire_release.runtime.o /build/source/build/test/generator/acquire_release.runtime.o
cd /build/source/build/test/generator &amp;&amp; /build/source/build/tools/gengen -r acquire_release.runtime -o . -e object target=host
Unhandled exception: Error: For SVE/SVE2 support, target_vector_bits=&lt;size&gt; must be set in target.

[1989/3873] Building CXX object test/generator/CMakeFiles/memory_profiler_mandelbrot.generator.dir/memory_profiler_mandelbrot_generator.cpp.o
[1990/3873] Linking CXX executable test/generator/variable_num_threads.generator
[1991/3873] Linking CXX executable test/generator/user_context_insanity.generator
ninja: build stopped: subcommand failed.</pre>

python313Packages.halide
<pre>[1952/4122] Building CXX object test/generator/CMakeFiles/nested_externs.generator.dir/nested_externs_generator.cpp.o
[1953/4122] Building CXX object test/generator/CMakeFiles/opencl_runtime.generator.dir/opencl_runtime_generator.cpp.o
[1954/4122] Building CXX object test/generator/CMakeFiles/output_assign.generator.dir/output_assign_generator.cpp.o
[1955/4122] Building CXX object test/generator/CMakeFiles/metadata_tester.generator.dir/metadata_tester_generator.cpp.o
[1956/4122] Building CXX object test/generator/CMakeFiles/rdom_input.generator.dir/rdom_input_generator.cpp.o
[1957/4122] Building CXX object test/generator/CMakeFiles/pyramid.generator.dir/pyramid_generator.cpp.o
[1958/4122] Building CXX object test/generator/CMakeFiles/string_param.generator.dir/string_param_generator.cpp.o
[1959/4122] Building CXX object test/generator/CMakeFiles/shuffler.generator.dir/shuffler_generator.cpp.o
[1960/4122] Building CXX object test/generator/CMakeFiles/templated.generator.dir/templated_generator.cpp.o
[1961/4122] Building CXX object test/generator/CMakeFiles/user_context.generator.dir/user_context_generator.cpp.o
[1962/4122] Linking CXX shared module python_bindings/src/halide/Release/halide/halide_.cpython-313-aarch64-linux-gnu.so
[1963/4122] Generating app_aot_bilateral_grid.runtime.o
FAILED: [code=255] python_bindings/apps/app_aot_bilateral_grid.runtime.o /build/source/build/python_bindings/apps/app_aot_bilateral_grid.runtime.o
cd /build/source/build/python_bindings/apps &amp;&amp; /build/source/build/tools/gengen -r app_aot_bilateral_grid.runtime -o . -e object target=host
Unhandled exception: Error: For SVE/SVE2 support, target_vector_bits=&lt;size&gt; must be set in target.

[1964/4122] Building CXX object test/generator/CMakeFiles/tiled_blur.generator.dir/tiled_blur_generator.cpp.o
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
