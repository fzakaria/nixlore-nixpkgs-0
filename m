From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.jax (with CUDA)
Date: Thu, 25 Sep 2025 12:10:25 +0000
Message-ID: <445824.c3333644037@nixpkgs.nixlore.dev>
In-Reply-To: <445824@nixpkgs.nixlore.dev>
References: <445824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445824#issuecomment-3333644037
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Build #4515087](https://nixbuild.net/builds/4515087?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgg-KC0wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEI_KkwISJAgAEiBgqSWMUSk8OTjBWjSdJh1B_HMv439w6hnUzB-il54fohpAV8vrzG9awMY_AWhewmugAzXKpWPC720UQ4Pu8tZCc0iav_fuSLYLL8j1dFI1O_I0jIW3ui1C1Icyw_QrQfL2CyIiCiD6E5UmJVa__pgurwazEa1XH9p4GFzaTopoDV9LBRzi_Q==) also crashed during the test session, relevant logs:
```console
.....................ssssss............................................. [ 92%]
........................................................................ [ 92%]
........................................................................ [ 93%]
........................................................................ [ 93%]
........................................................................ [ 93%]
................F......F......F....F.......F.....F.......F.......F...... [ 93%]
.F......F...........F....F.....F...F......F......F....F.....F.......F... [ 93%]
....F......F......F........F.........F.......F....F..................F.. [ 93%]
........................................................................ [ 93%]
........................................................................ [ 94%]
.............................F....F..................................... [ 94%]
[gw1] node down: Not properly terminated
F
replacing crashed worker gw1
```
...
```console
=========================== short test summary info ============================
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_threefry_partitionable_arr_poly_False_shape_poly_False_replace_True_use_p_False - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_7>, { broadcast_add_fusion.6 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_threefry_partitionable_arr_poly_False_shape_poly_False_replace_True_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_1>, { call_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_threefry_partitionable_arr_poly_False_shape_poly_True_replace_False_use_p_False - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_6>, { broadcast_add_fusion.5 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_threefry_partitionable_arr_poly_False_shape_poly_True_replace_False_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_1>, { call_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_threefry_partitionable_arr_poly_False_shape_poly_True_replace_True_use_p_False - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { iota.1_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_threefry_partitionable_arr_poly_False_shape_poly_True_replace_True_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { broadcast_add_fusion.2 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_threefry_partitionable_arr_poly_True_shape_poly_False_replace_False_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { broadcast_add_fusion.2 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_threefry_partitionable_arr_poly_True_shape_poly_False_replace_True_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { broadcast_add_fusion.2 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_threefry_partitionable_arr_poly_True_shape_poly_True_replace_False_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { broadcast_add_fusion.2 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_threefry_partitionable_arr_poly_True_shape_poly_True_replace_True_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { broadcast_add_fusion.2 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_unsafe_rbg_arr_poly_False_shape_poly_False_replace_False_use_p_False - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_3>, { convert_bitcast_fusion.3 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_unsafe_rbg_arr_poly_False_shape_poly_False_replace_False_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { convert_bitcast_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_unsafe_rbg_arr_poly_False_shape_poly_False_replace_True_use_p_False - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { region_0.1 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_unsafe_rbg_arr_poly_False_shape_poly_False_replace_True_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_5>, { shift-left_reduce_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_unsafe_rbg_arr_poly_False_shape_poly_True_replace_False_use_p_False - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { convert_bitcast_fusion.2 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_unsafe_rbg_arr_poly_False_shape_poly_True_replace_False_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_5>, { shift-left_reduce_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_unsafe_rbg_arr_poly_False_shape_poly_True_replace_True_use_p_False - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { iota.1_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_unsafe_rbg_arr_poly_False_shape_poly_True_replace_True_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_5>, { shift-left_reduce_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_unsafe_rbg_arr_poly_True_shape_poly_False_replace_False_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { convert_bitcast_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_unsafe_rbg_arr_poly_True_shape_poly_False_replace_True_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_5>, { shift-left_reduce_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_unsafe_rbg_arr_poly_True_shape_poly_True_replace_False_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { convert_bitcast_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_choice_unsafe_rbg_arr_poly_True_shape_poly_True_replace_True_use_p_True - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { compare-greater-than.1 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_gamma_threefry_non_partitionable - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_9>, { add.794_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_gamma_threefry_partitionable - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_21>, { slice.216_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_gamma_unsafe_rbg - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_26>, { slice_bitcast_fusion.3 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_split_threefry_non_partitionable - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_1>, { broadcast_add_fusion.2 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_split_threefry_partitionable - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_5>, { slice_bitcast_fusion.1 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_scatter_grad_ - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { add_broadcast_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_scatter_grad_poly_indices - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { add_bitcast_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_vmap_scatter_max_no_xla_non_unique_indices_shape_float32_3_5_4_scatterindices_1_1_updateshape_3_2_4_dimension_numbers_ScatterDimensionNumbers_update_window_dims_0_2_inserted_window_dims_1_scatter_dims_to_operand_dims_1_operand_batching_dims_scatter_indices_batching_dims_indicesaresorted_False_uniqueindices_False_mode_GatherScatterMode_PROMISE_IN_BOUNDS_enablexla_False
========= 30 failed, 29930 passed, 20204 skipped in 4582.08s (1:16:22) =========
[nixbuild.net] Build 4515087 finished in an hour with status 'build_failed'. Max memory usage was 26.8 of 50.0 GB. Average CPU utilization was 49% of 8 CPUs.
```
#### Resource Usage
| Resource allocation     | 8 CPUs / 50000 MB |
|-------------------------|-------------------|
| Consumed build time     | 10.23 CPU hours    |
| Peak memory use         | 	26.54 GB               |
| Peak storage use        | 	249.91 MB               |
