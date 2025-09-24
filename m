From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.jax (with CUDA)
Date: Wed, 24 Sep 2025 15:53:23 +0000
Message-ID: <445824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445824
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/659e1897c70b112dee2ca33c96390c4c4ae1130b.tar.gz --expr 'with import <nixpkgs> { config = { allowUnfree = true; cudaSupport = true; }; }; python312Packages.jax'
```
or
```
nix build --impure --expr '
  let
    pkgs = import (builtins.fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/659e1897c70b112dee2ca33c96390c4c4ae1130b.tar.gz";
      sha256 = "sha256:1kc9asbrr61lqclfkpbnspny7nx94ph9r3y1wbcb73jx1v4wpv9b";
    }) { 
      config = { 
        allowUnfree = true; 
        cudaSupport = true; 
      }; 
    };
  in pkgs.python312Packages.jax
'
```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console

backend = <jaxlib._jax.Client object at 0x7fffc61d3030>
module = <jaxlib.mlir._mlir_libs._mlir.ir.Module object at 0x7ffeaaa030b0>
executable_devices = (CpuDevice(id=0),)
options = <jaxlib._jax.CompileOptions object at 0x55563b5ac400>
host_callbacks = ()

    @profiler.annotate_function
    def backend_compile_and_load(
        backend: xc.Client,
        module: ir.Module,
        executable_devices: xc.DeviceList,
        options: xc.CompileOptions,
        host_callbacks: Sequence[Any],
    ) -> xc.LoadedExecutable:
      sym_name = module.operation.attributes['sym_name']
      module_name = ir.StringAttr(sym_name).value
      # Convert ir.Module to a string representation, unless the backend
      # explicitly flags the ability to handle a module directly (avoiding the
      # overhead of back and forth conversions).
      # TODO(slebedev): Change the backend.compile() to accept ir.Module.
      built_c: Any
      if getattr(backend, "needs_str_ir", True):
        built_c = mlir.module_to_bytecode(module)
      else:
        built_c = module
    
      if (options.executable_build_options.fdo_profile is not None
          and len(options.executable_build_options.fdo_profile)):
        logger.debug(
            "Compiling module %s with FDO profile of length %d",
            module_name,
            len(options.executable_build_options.fdo_profile),
        )
    
      try:
        # we use a separate function call to ensure that XLA compilation appears
        # separately in Python profiling results
        # TODO(dsuo): Simplify this logic once we delete _jax.CompileOnlyPyClient.
        if isinstance(backend, _jax.CompileOnlyPyClient):
          if host_callbacks:
            return backend.compile(
                built_c,
                executable_devices=executable_devices,  # type: ignore
                compile_options=options,
                host_callbacks=host_callbacks,  # type: ignore
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
          return backend.compile(
              built_c, executable_devices=executable_devices, compile_options=options)  # type: ignore
        else:
          if host_callbacks:
            return backend.compile_and_load(
                built_c,
                executable_devices=executable_devices,
                compile_options=options,
                host_callbacks=host_callbacks,
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
>         return backend.compile_and_load(
              built_c,
              executable_devices=executable_devices,
              compile_options=options,
          )
E         jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { approx_top_k.26_kernel }) }

jax/_src/compiler.py:378: XlaRuntimeError
----------------------------- Captured stderr call -----------------------------
E0924 14:32:34.220771    2105 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
E0924 14:32:34.235788    2103 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
_ ShapePolyHarnessesTest.test_harness_vmap_approx_top_k_large_True_max_False_op_bfloat16_16_256_ _
[gw2] linux -- Python 3.12.11 /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12

self = <tests.shape_poly_test.ShapePolyHarnessesTest testMethod=test_harness_vmap_approx_top_k_large_True_max_False_op_bfloat16_16_256_>
harness = <tests.shape_poly_test.PolyHarness object at 0x7fff08672f60>

    @test_harnesses.parameterized(
        _flatten_harnesses(_POLY_SHAPE_TEST_HARNESSES),
        #one_containing="",
    )
    def test_harness(self, harness: PolyHarness):
      # We do not expect the associative scan error on TPUs
      if harness.expect_error == expect_error_associative_scan and jtu.test_device_matches(["tpu"]):
        harness.expect_error = None
    
      if harness.group_name == "schur" and not jtu.test_device_matches(["cpu"]):
        raise unittest.SkipTest("schur decomposition is only implemented on CPU.")
    
      if "fft_fft_type" in harness.fullname:
        if "nr_fft_lengths_2" in harness.fullname:
          raise unittest.SkipTest("native serialization with shape polymorphism not implemented for fft with non-constant fft_lengths on GPU and TPU")
    
      if harness.group_name == "vmap_eigh":
        raise unittest.SkipTest(
            "Should not compare eigendecompositions for equality directly"
            "because eigenvalues are sorted.")
    
      if harness.group_name == "vmap_tan":
        # Tan (b/274462307) require support for custom call stablehlo.tan.
        raise unittest.SkipTest(
            "native lowering with shape polymorphism requires additional StableHLO feature support")
    
      if (jtu.test_device_matches(["cpu", "gpu"]) and
          harness.fullname in [
              "cumsum_reduce_axis_poly", "cumprod_reduce_axis_poly",
              "cummin_reduce_axis_poly", "cummax_reduce_axis_poly",
              "cumlogsumexp_reduce_axis_poly",
              "jnp_insert_insert_constant", "jnp_insert_insert_poly",
              "jnp_nonzero_size_constant", "jnp_nonzero_size_poly"]):
        # Need associative scan reductions on CPU and GPU. On TPU we use the
        # reduce_window HLO, but on CPU and GPU (with axis size >= 32) we use
        # a recursive associative scan that we cannot express with shape
        # polymorphism.
        raise unittest.SkipTest(
            "native serialization with shape polymorphism not implemented for window_reductions on CPU and GPU")
    
      if harness.group_name == "vmap_conv_general_dilated":
        # https://github.com/openxla/stablehlo/issues/1268
        raise unittest.SkipTest("Need more dynamism for DynamicConvOp")
    
      if harness.group_name == "eig" and not jtu.test_device_matches(["cpu"]):
        raise unittest.SkipTest("JAX implements eig only on CPU.")
    
      if (harness.group_name in ("eigh", "svd") and
          not harness.polymorphic_shapes[0].endswith("...") and
          jtu.test_device_matches(["tpu"])):
        raise unittest.SkipTest(
            "Shape polymorphism for Eigh and Svd is only supported for batch dimensions on TPU.")
    
      config_flags = harness.override_jax_config_flags
      # Update this here rather than in harness object because vmap_random_gamma is derived
      # from test_harnesses.all_harnesses, which strips override_jax_config_flags.
      if "random_gamma" in harness.group_name:
        config_flags = {**config_flags, "jax_debug_key_reuse": False}
    
      # TPU precision is a little lower since we swap the order of matmul operands.
      if "cholesky" in harness.group_name and jtu.test_device_matches(["tpu"]):
        harness.tol = 5e-5
    
      with jtu.thread_local_config_context(**config_flags):
>       harness.run_test(self)

tests/shape_poly_test.py:3709: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/shape_poly_test.py:1336: in run_test
    res_jax_exported = exp.call(*args)
                       ^^^^^^^^^^^^^^^
jax/_src/export/_export.py:312: in call
    return call_exported(self)(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/export/_export.py:1334: in f_imported
    res_flat = f_flat(*args_flat)
               ^^^^^^^^^^^^^^^^^^
jax/_src/custom_derivatives.py:747: in __call__
    out_flat = custom_vjp_call_p.bind(flat_fun, flat_fwd, flat_bwd,
jax/_src/custom_derivatives.py:999: in bind
    return self._true_bind(*args, **params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:650: in _true_bind
    return self.bind_with_trace(prev_trace, args, params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/custom_derivatives.py:1003: in bind_with_trace
    return trace.process_custom_vjp_call(self, fun, fwd, bwd, tracers, **params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:1210: in process_custom_vjp_call
    return fun.call_wrapped(*tracers)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/linear_util.py:212: in call_wrapped
    return self.f_transformed(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/custom_derivatives.py:87: in _flatten_fun_nokwargs
    ans = f(*py_args)
          ^^^^^^^^^^^
jax/_src/custom_derivatives.py:757: in _check_primal_refs
    out = f(*args)
          ^^^^^^^^
jax/_src/linear_util.py:429: in _get_result_paths_thunk
    ans = _fun(*args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^
jax/_src/export/_export.py:1290: in f_flat
    return call_exported_p.bind(*args_flat, exported=exported)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:634: in bind
    return self._true_bind(*args, **params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:650: in _true_bind
    return self.bind_with_trace(prev_trace, args, params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:662: in bind_with_trace
    return trace.process_primitive(self, args, params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:1189: in process_primitive
    return primitive.impl(*args, **params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/export/_export.py:1410: in _call_exported_impl
    return dispatch.apply_primitive(call_exported_p, *args, exported=exported)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/dispatch.py:90: in apply_primitive
    outs = fun(*args)
           ^^^^^^^^^^
jax/_src/pjit.py:268: in cache_miss
    executable, pgle_profiler, const_args) = _python_pjit_helper(
jax/_src/pjit.py:147: in _python_pjit_helper
    out_flat, compiled, profiler, const_args = _pjit_call_impl_python(
jax/_src/pjit.py:1758: in _pjit_call_impl_python
    compiled = computation.compile()
               ^^^^^^^^^^^^^^^^^^^^^
jax/_src/interpreters/pxla.py:2537: in compile
    executable = UnloadedMeshExecutable.from_hlo(
jax/_src/interpreters/pxla.py:3083: in from_hlo
    xla_executable = _cached_compilation(
jax/_src/interpreters/pxla.py:2864: in _cached_compilation
    xla_executable = compiler.compile_or_get_cached(
jax/_src/compiler.py:494: in compile_or_get_cached
    return _compile_and_write_cache(
jax/_src/compiler.py:762: in _compile_and_write_cache
    executable = backend_compile_and_load(
jax/_src/profiler.py:364: in wrapper
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
jax/_src/compiler.py:388: in backend_compile_and_load
    raise e
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <jaxlib._jax.Client object at 0x7fffc61d3030>
module = <jaxlib.mlir._mlir_libs._mlir.ir.Module object at 0x7ffe9fce76f0>
executable_devices = (CpuDevice(id=0),)
options = <jaxlib._jax.CompileOptions object at 0x55563b79cab0>
host_callbacks = ()

    @profiler.annotate_function
    def backend_compile_and_load(
        backend: xc.Client,
        module: ir.Module,
        executable_devices: xc.DeviceList,
        options: xc.CompileOptions,
        host_callbacks: Sequence[Any],
    ) -> xc.LoadedExecutable:
      sym_name = module.operation.attributes['sym_name']
      module_name = ir.StringAttr(sym_name).value
      # Convert ir.Module to a string representation, unless the backend
      # explicitly flags the ability to handle a module directly (avoiding the
      # overhead of back and forth conversions).
      # TODO(slebedev): Change the backend.compile() to accept ir.Module.
      built_c: Any
      if getattr(backend, "needs_str_ir", True):
        built_c = mlir.module_to_bytecode(module)
      else:
        built_c = module
    
      if (options.executable_build_options.fdo_profile is not None
          and len(options.executable_build_options.fdo_profile)):
        logger.debug(
            "Compiling module %s with FDO profile of length %d",
            module_name,
            len(options.executable_build_options.fdo_profile),
        )
    
      try:
        # we use a separate function call to ensure that XLA compilation appears
        # separately in Python profiling results
        # TODO(dsuo): Simplify this logic once we delete _jax.CompileOnlyPyClient.
        if isinstance(backend, _jax.CompileOnlyPyClient):
          if host_callbacks:
            return backend.compile(
                built_c,
                executable_devices=executable_devices,  # type: ignore
                compile_options=options,
                host_callbacks=host_callbacks,  # type: ignore
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
          return backend.compile(
              built_c, executable_devices=executable_devices, compile_options=options)  # type: ignore
        else:
          if host_callbacks:
            return backend.compile_and_load(
                built_c,
                executable_devices=executable_devices,
                compile_options=options,
                host_callbacks=host_callbacks,
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
>         return backend.compile_and_load(
              built_c,
              executable_devices=executable_devices,
              compile_options=options,
          )
E         jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_3>, { slice_convert_fusion }) }

jax/_src/compiler.py:378: XlaRuntimeError
----------------------------- Captured stderr call -----------------------------
E0924 14:32:35.424234    2103 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
E0924 14:32:35.429722    2103 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
E0924 14:32:35.430363    2105 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
E0924 14:32:35.432019    2104 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
_ ShapePolyHarnessesTest.test_harness_vmap_approx_top_k_large_True_max_False_op_bfloat16_2048_ _
[gw2] linux -- Python 3.12.11 /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12

self = <tests.shape_poly_test.ShapePolyHarnessesTest testMethod=test_harness_vmap_approx_top_k_large_True_max_False_op_bfloat16_2048_>
harness = <tests.shape_poly_test.PolyHarness object at 0x7fff08672db0>

    @test_harnesses.parameterized(
        _flatten_harnesses(_POLY_SHAPE_TEST_HARNESSES),
        #one_containing="",
    )
    def test_harness(self, harness: PolyHarness):
      # We do not expect the associative scan error on TPUs
      if harness.expect_error == expect_error_associative_scan and jtu.test_device_matches(["tpu"]):
        harness.expect_error = None
    
      if harness.group_name == "schur" and not jtu.test_device_matches(["cpu"]):
        raise unittest.SkipTest("schur decomposition is only implemented on CPU.")
    
      if "fft_fft_type" in harness.fullname:
        if "nr_fft_lengths_2" in harness.fullname:
          raise unittest.SkipTest("native serialization with shape polymorphism not implemented for fft with non-constant fft_lengths on GPU and TPU")
    
      if harness.group_name == "vmap_eigh":
        raise unittest.SkipTest(
            "Should not compare eigendecompositions for equality directly"
            "because eigenvalues are sorted.")
    
      if harness.group_name == "vmap_tan":
        # Tan (b/274462307) require support for custom call stablehlo.tan.
        raise unittest.SkipTest(
            "native lowering with shape polymorphism requires additional StableHLO feature support")
    
      if (jtu.test_device_matches(["cpu", "gpu"]) and
          harness.fullname in [
              "cumsum_reduce_axis_poly", "cumprod_reduce_axis_poly",
              "cummin_reduce_axis_poly", "cummax_reduce_axis_poly",
              "cumlogsumexp_reduce_axis_poly",
              "jnp_insert_insert_constant", "jnp_insert_insert_poly",
              "jnp_nonzero_size_constant", "jnp_nonzero_size_poly"]):
        # Need associative scan reductions on CPU and GPU. On TPU we use the
        # reduce_window HLO, but on CPU and GPU (with axis size >= 32) we use
        # a recursive associative scan that we cannot express with shape
        # polymorphism.
        raise unittest.SkipTest(
            "native serialization with shape polymorphism not implemented for window_reductions on CPU and GPU")
    
      if harness.group_name == "vmap_conv_general_dilated":
        # https://github.com/openxla/stablehlo/issues/1268
        raise unittest.SkipTest("Need more dynamism for DynamicConvOp")
    
      if harness.group_name == "eig" and not jtu.test_device_matches(["cpu"]):
        raise unittest.SkipTest("JAX implements eig only on CPU.")
    
      if (harness.group_name in ("eigh", "svd") and
          not harness.polymorphic_shapes[0].endswith("...") and
          jtu.test_device_matches(["tpu"])):
        raise unittest.SkipTest(
            "Shape polymorphism for Eigh and Svd is only supported for batch dimensions on TPU.")
    
      config_flags = harness.override_jax_config_flags
      # Update this here rather than in harness object because vmap_random_gamma is derived
      # from test_harnesses.all_harnesses, which strips override_jax_config_flags.
      if "random_gamma" in harness.group_name:
        config_flags = {**config_flags, "jax_debug_key_reuse": False}
    
      # TPU precision is a little lower since we swap the order of matmul operands.
      if "cholesky" in harness.group_name and jtu.test_device_matches(["tpu"]):
        harness.tol = 5e-5
    
      with jtu.thread_local_config_context(**config_flags):
>       harness.run_test(self)

tests/shape_poly_test.py:3709: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/shape_poly_test.py:1335: in run_test
    res_jax_native = f_jax(*args)
                     ^^^^^^^^^^^^
jax/_src/pjit.py:268: in cache_miss
    executable, pgle_profiler, const_args) = _python_pjit_helper(
jax/_src/pjit.py:147: in _python_pjit_helper
    out_flat, compiled, profiler, const_args = _pjit_call_impl_python(
jax/_src/pjit.py:1758: in _pjit_call_impl_python
    compiled = computation.compile()
               ^^^^^^^^^^^^^^^^^^^^^
jax/_src/interpreters/pxla.py:2537: in compile
    executable = UnloadedMeshExecutable.from_hlo(
jax/_src/interpreters/pxla.py:3083: in from_hlo
    xla_executable = _cached_compilation(
jax/_src/interpreters/pxla.py:2864: in _cached_compilation
    xla_executable = compiler.compile_or_get_cached(
jax/_src/compiler.py:494: in compile_or_get_cached
    return _compile_and_write_cache(
jax/_src/compiler.py:762: in _compile_and_write_cache
    executable = backend_compile_and_load(
jax/_src/profiler.py:364: in wrapper
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
jax/_src/compiler.py:388: in backend_compile_and_load
    raise e
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <jaxlib._jax.Client object at 0x7fffc61d3030>
module = <jaxlib.mlir._mlir_libs._mlir.ir.Module object at 0x7ffea3a2c810>
executable_devices = (CpuDevice(id=0),)
options = <jaxlib._jax.CompileOptions object at 0x5556053b1080>
host_callbacks = ()

    @profiler.annotate_function
    def backend_compile_and_load(
        backend: xc.Client,
        module: ir.Module,
        executable_devices: xc.DeviceList,
        options: xc.CompileOptions,
        host_callbacks: Sequence[Any],
    ) -> xc.LoadedExecutable:
      sym_name = module.operation.attributes['sym_name']
      module_name = ir.StringAttr(sym_name).value
      # Convert ir.Module to a string representation, unless the backend
      # explicitly flags the ability to handle a module directly (avoiding the
      # overhead of back and forth conversions).
      # TODO(slebedev): Change the backend.compile() to accept ir.Module.
      built_c: Any
      if getattr(backend, "needs_str_ir", True):
        built_c = mlir.module_to_bytecode(module)
      else:
        built_c = module
    
      if (options.executable_build_options.fdo_profile is not None
          and len(options.executable_build_options.fdo_profile)):
        logger.debug(
            "Compiling module %s with FDO profile of length %d",
            module_name,
            len(options.executable_build_options.fdo_profile),
        )
    
      try:
        # we use a separate function call to ensure that XLA compilation appears
        # separately in Python profiling results
        # TODO(dsuo): Simplify this logic once we delete _jax.CompileOnlyPyClient.
        if isinstance(backend, _jax.CompileOnlyPyClient):
          if host_callbacks:
            return backend.compile(
                built_c,
                executable_devices=executable_devices,  # type: ignore
                compile_options=options,
                host_callbacks=host_callbacks,  # type: ignore
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
          return backend.compile(
              built_c, executable_devices=executable_devices, compile_options=options)  # type: ignore
        else:
          if host_callbacks:
            return backend.compile_and_load(
                built_c,
                executable_devices=executable_devices,
                compile_options=options,
                host_callbacks=host_callbacks,
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
>         return backend.compile_and_load(
              built_c,
              executable_devices=executable_devices,
              compile_options=options,
          )
E         jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_1>, { convert.2_kernel }) }

jax/_src/compiler.py:378: XlaRuntimeError
----------------------------- Captured stderr call -----------------------------
E0924 14:32:36.314915    2103 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
E0924 14:32:36.324852    2105 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
_ ShapePolyHarnessesTest.test_harness_vmap_approx_top_k_large_True_max_True_op_bfloat16_16_256_ _
[gw2] linux -- Python 3.12.11 /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12

self = <tests.shape_poly_test.ShapePolyHarnessesTest testMethod=test_harness_vmap_approx_top_k_large_True_max_True_op_bfloat16_16_256_>
harness = <tests.shape_poly_test.PolyHarness object at 0x7fff08672a50>

    @test_harnesses.parameterized(
        _flatten_harnesses(_POLY_SHAPE_TEST_HARNESSES),
        #one_containing="",
    )
    def test_harness(self, harness: PolyHarness):
      # We do not expect the associative scan error on TPUs
      if harness.expect_error == expect_error_associative_scan and jtu.test_device_matches(["tpu"]):
        harness.expect_error = None
    
      if harness.group_name == "schur" and not jtu.test_device_matches(["cpu"]):
        raise unittest.SkipTest("schur decomposition is only implemented on CPU.")
    
      if "fft_fft_type" in harness.fullname:
        if "nr_fft_lengths_2" in harness.fullname:
          raise unittest.SkipTest("native serialization with shape polymorphism not implemented for fft with non-constant fft_lengths on GPU and TPU")
    
      if harness.group_name == "vmap_eigh":
        raise unittest.SkipTest(
            "Should not compare eigendecompositions for equality directly"
            "because eigenvalues are sorted.")
    
      if harness.group_name == "vmap_tan":
        # Tan (b/274462307) require support for custom call stablehlo.tan.
        raise unittest.SkipTest(
            "native lowering with shape polymorphism requires additional StableHLO feature support")
    
      if (jtu.test_device_matches(["cpu", "gpu"]) and
          harness.fullname in [
              "cumsum_reduce_axis_poly", "cumprod_reduce_axis_poly",
              "cummin_reduce_axis_poly", "cummax_reduce_axis_poly",
              "cumlogsumexp_reduce_axis_poly",
              "jnp_insert_insert_constant", "jnp_insert_insert_poly",
              "jnp_nonzero_size_constant", "jnp_nonzero_size_poly"]):
        # Need associative scan reductions on CPU and GPU. On TPU we use the
        # reduce_window HLO, but on CPU and GPU (with axis size >= 32) we use
        # a recursive associative scan that we cannot express with shape
        # polymorphism.
        raise unittest.SkipTest(
            "native serialization with shape polymorphism not implemented for window_reductions on CPU and GPU")
    
      if harness.group_name == "vmap_conv_general_dilated":
        # https://github.com/openxla/stablehlo/issues/1268
        raise unittest.SkipTest("Need more dynamism for DynamicConvOp")
    
      if harness.group_name == "eig" and not jtu.test_device_matches(["cpu"]):
        raise unittest.SkipTest("JAX implements eig only on CPU.")
    
      if (harness.group_name in ("eigh", "svd") and
          not harness.polymorphic_shapes[0].endswith("...") and
          jtu.test_device_matches(["tpu"])):
        raise unittest.SkipTest(
            "Shape polymorphism for Eigh and Svd is only supported for batch dimensions on TPU.")
    
      config_flags = harness.override_jax_config_flags
      # Update this here rather than in harness object because vmap_random_gamma is derived
      # from test_harnesses.all_harnesses, which strips override_jax_config_flags.
      if "random_gamma" in harness.group_name:
        config_flags = {**config_flags, "jax_debug_key_reuse": False}
    
      # TPU precision is a little lower since we swap the order of matmul operands.
      if "cholesky" in harness.group_name and jtu.test_device_matches(["tpu"]):
        harness.tol = 5e-5
    
      with jtu.thread_local_config_context(**config_flags):
>       harness.run_test(self)

tests/shape_poly_test.py:3709: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/shape_poly_test.py:1335: in run_test
    res_jax_native = f_jax(*args)
                     ^^^^^^^^^^^^
jax/_src/pjit.py:268: in cache_miss
    executable, pgle_profiler, const_args) = _python_pjit_helper(
jax/_src/pjit.py:147: in _python_pjit_helper
    out_flat, compiled, profiler, const_args = _pjit_call_impl_python(
jax/_src/pjit.py:1758: in _pjit_call_impl_python
    compiled = computation.compile()
               ^^^^^^^^^^^^^^^^^^^^^
jax/_src/interpreters/pxla.py:2537: in compile
    executable = UnloadedMeshExecutable.from_hlo(
jax/_src/interpreters/pxla.py:3083: in from_hlo
    xla_executable = _cached_compilation(
jax/_src/interpreters/pxla.py:2864: in _cached_compilation
    xla_executable = compiler.compile_or_get_cached(
jax/_src/compiler.py:494: in compile_or_get_cached
    return _compile_and_write_cache(
jax/_src/compiler.py:762: in _compile_and_write_cache
    executable = backend_compile_and_load(
jax/_src/profiler.py:364: in wrapper
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
jax/_src/compiler.py:388: in backend_compile_and_load
    raise e
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <jaxlib._jax.Client object at 0x7fffc61d3030>
module = <jaxlib.mlir._mlir_libs._mlir.ir.Module object at 0x7ffea3a4fb00>
executable_devices = (CpuDevice(id=0),)
options = <jaxlib._jax.CompileOptions object at 0x5555c48115d0>
host_callbacks = ()

    @profiler.annotate_function
    def backend_compile_and_load(
        backend: xc.Client,
        module: ir.Module,
        executable_devices: xc.DeviceList,
        options: xc.CompileOptions,
        host_callbacks: Sequence[Any],
    ) -> xc.LoadedExecutable:
      sym_name = module.operation.attributes['sym_name']
      module_name = ir.StringAttr(sym_name).value
      # Convert ir.Module to a string representation, unless the backend
      # explicitly flags the ability to handle a module directly (avoiding the
      # overhead of back and forth conversions).
      # TODO(slebedev): Change the backend.compile() to accept ir.Module.
      built_c: Any
      if getattr(backend, "needs_str_ir", True):
        built_c = mlir.module_to_bytecode(module)
      else:
        built_c = module
    
      if (options.executable_build_options.fdo_profile is not None
          and len(options.executable_build_options.fdo_profile)):
        logger.debug(
            "Compiling module %s with FDO profile of length %d",
            module_name,
            len(options.executable_build_options.fdo_profile),
        )
    
      try:
        # we use a separate function call to ensure that XLA compilation appears
        # separately in Python profiling results
        # TODO(dsuo): Simplify this logic once we delete _jax.CompileOnlyPyClient.
        if isinstance(backend, _jax.CompileOnlyPyClient):
          if host_callbacks:
            return backend.compile(
                built_c,
                executable_devices=executable_devices,  # type: ignore
                compile_options=options,
                host_callbacks=host_callbacks,  # type: ignore
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
          return backend.compile(
              built_c, executable_devices=executable_devices, compile_options=options)  # type: ignore
        else:
          if host_callbacks:
            return backend.compile_and_load(
                built_c,
                executable_devices=executable_devices,
                compile_options=options,
                host_callbacks=host_callbacks,
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
>         return backend.compile_and_load(
              built_c,
              executable_devices=executable_devices,
              compile_options=options,
          )
E         jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_3>, { slice_convert_fusion }) }

jax/_src/compiler.py:378: XlaRuntimeError
----------------------------- Captured stderr call -----------------------------
E0924 14:32:36.761446    2105 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
_ ShapePolyHarnessesTest.test_harness_vmap_approx_top_k_large_True_max_True_op_bfloat16_2048_ _
[gw2] linux -- Python 3.12.11 /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12

self = <tests.shape_poly_test.ShapePolyHarnessesTest testMethod=test_harness_vmap_approx_top_k_large_True_max_True_op_bfloat16_2048_>
harness = <tests.shape_poly_test.PolyHarness object at 0x7fff086728a0>

    @test_harnesses.parameterized(
        _flatten_harnesses(_POLY_SHAPE_TEST_HARNESSES),
        #one_containing="",
    )
    def test_harness(self, harness: PolyHarness):
      # We do not expect the associative scan error on TPUs
      if harness.expect_error == expect_error_associative_scan and jtu.test_device_matches(["tpu"]):
        harness.expect_error = None
    
      if harness.group_name == "schur" and not jtu.test_device_matches(["cpu"]):
        raise unittest.SkipTest("schur decomposition is only implemented on CPU.")
    
      if "fft_fft_type" in harness.fullname:
        if "nr_fft_lengths_2" in harness.fullname:
          raise unittest.SkipTest("native serialization with shape polymorphism not implemented for fft with non-constant fft_lengths on GPU and TPU")
    
      if harness.group_name == "vmap_eigh":
        raise unittest.SkipTest(
            "Should not compare eigendecompositions for equality directly"
            "because eigenvalues are sorted.")
    
      if harness.group_name == "vmap_tan":
        # Tan (b/274462307) require support for custom call stablehlo.tan.
        raise unittest.SkipTest(
            "native lowering with shape polymorphism requires additional StableHLO feature support")
    
      if (jtu.test_device_matches(["cpu", "gpu"]) and
          harness.fullname in [
              "cumsum_reduce_axis_poly", "cumprod_reduce_axis_poly",
              "cummin_reduce_axis_poly", "cummax_reduce_axis_poly",
              "cumlogsumexp_reduce_axis_poly",
              "jnp_insert_insert_constant", "jnp_insert_insert_poly",
              "jnp_nonzero_size_constant", "jnp_nonzero_size_poly"]):
        # Need associative scan reductions on CPU and GPU. On TPU we use the
        # reduce_window HLO, but on CPU and GPU (with axis size >= 32) we use
        # a recursive associative scan that we cannot express with shape
        # polymorphism.
        raise unittest.SkipTest(
            "native serialization with shape polymorphism not implemented for window_reductions on CPU and GPU")
    
      if harness.group_name == "vmap_conv_general_dilated":
        # https://github.com/openxla/stablehlo/issues/1268
        raise unittest.SkipTest("Need more dynamism for DynamicConvOp")
    
      if harness.group_name == "eig" and not jtu.test_device_matches(["cpu"]):
        raise unittest.SkipTest("JAX implements eig only on CPU.")
    
      if (harness.group_name in ("eigh", "svd") and
          not harness.polymorphic_shapes[0].endswith("...") and
          jtu.test_device_matches(["tpu"])):
        raise unittest.SkipTest(
            "Shape polymorphism for Eigh and Svd is only supported for batch dimensions on TPU.")
    
      config_flags = harness.override_jax_config_flags
      # Update this here rather than in harness object because vmap_random_gamma is derived
      # from test_harnesses.all_harnesses, which strips override_jax_config_flags.
      if "random_gamma" in harness.group_name:
        config_flags = {**config_flags, "jax_debug_key_reuse": False}
    
      # TPU precision is a little lower since we swap the order of matmul operands.
      if "cholesky" in harness.group_name and jtu.test_device_matches(["tpu"]):
        harness.tol = 5e-5
    
      with jtu.thread_local_config_context(**config_flags):
>       harness.run_test(self)

tests/shape_poly_test.py:3709: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/shape_poly_test.py:1336: in run_test
    res_jax_exported = exp.call(*args)
                       ^^^^^^^^^^^^^^^
jax/_src/export/_export.py:312: in call
    return call_exported(self)(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/export/_export.py:1334: in f_imported
    res_flat = f_flat(*args_flat)
               ^^^^^^^^^^^^^^^^^^
jax/_src/custom_derivatives.py:747: in __call__
    out_flat = custom_vjp_call_p.bind(flat_fun, flat_fwd, flat_bwd,
jax/_src/custom_derivatives.py:999: in bind
    return self._true_bind(*args, **params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:650: in _true_bind
    return self.bind_with_trace(prev_trace, args, params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/custom_derivatives.py:1003: in bind_with_trace
    return trace.process_custom_vjp_call(self, fun, fwd, bwd, tracers, **params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:1210: in process_custom_vjp_call
    return fun.call_wrapped(*tracers)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/linear_util.py:212: in call_wrapped
    return self.f_transformed(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/custom_derivatives.py:87: in _flatten_fun_nokwargs
    ans = f(*py_args)
          ^^^^^^^^^^^
jax/_src/custom_derivatives.py:757: in _check_primal_refs
    out = f(*args)
          ^^^^^^^^
jax/_src/linear_util.py:429: in _get_result_paths_thunk
    ans = _fun(*args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^
jax/_src/export/_export.py:1290: in f_flat
    return call_exported_p.bind(*args_flat, exported=exported)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:634: in bind
    return self._true_bind(*args, **params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:650: in _true_bind
    return self.bind_with_trace(prev_trace, args, params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:662: in bind_with_trace
    return trace.process_primitive(self, args, params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:1189: in process_primitive
    return primitive.impl(*args, **params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/export/_export.py:1410: in _call_exported_impl
    return dispatch.apply_primitive(call_exported_p, *args, exported=exported)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/dispatch.py:90: in apply_primitive
    outs = fun(*args)
           ^^^^^^^^^^
jax/_src/pjit.py:268: in cache_miss
    executable, pgle_profiler, const_args) = _python_pjit_helper(
jax/_src/pjit.py:147: in _python_pjit_helper
    out_flat, compiled, profiler, const_args = _pjit_call_impl_python(
jax/_src/pjit.py:1758: in _pjit_call_impl_python
    compiled = computation.compile()
               ^^^^^^^^^^^^^^^^^^^^^
jax/_src/interpreters/pxla.py:2537: in compile
    executable = UnloadedMeshExecutable.from_hlo(
jax/_src/interpreters/pxla.py:3083: in from_hlo
    xla_executable = _cached_compilation(
jax/_src/interpreters/pxla.py:2864: in _cached_compilation
    xla_executable = compiler.compile_or_get_cached(
jax/_src/compiler.py:494: in compile_or_get_cached
    return _compile_and_write_cache(
jax/_src/compiler.py:762: in _compile_and_write_cache
    executable = backend_compile_and_load(
jax/_src/profiler.py:364: in wrapper
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
jax/_src/compiler.py:388: in backend_compile_and_load
    raise e
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <jaxlib._jax.Client object at 0x7fffc61d3030>
module = <jaxlib.mlir._mlir_libs._mlir.ir.Module object at 0x7ffec8991800>
executable_devices = (CpuDevice(id=0),)
options = <jaxlib._jax.CompileOptions object at 0x55563b9e3510>
host_callbacks = ()

    @profiler.annotate_function
    def backend_compile_and_load(
        backend: xc.Client,
        module: ir.Module,
        executable_devices: xc.DeviceList,
        options: xc.CompileOptions,
        host_callbacks: Sequence[Any],
    ) -> xc.LoadedExecutable:
      sym_name = module.operation.attributes['sym_name']
      module_name = ir.StringAttr(sym_name).value
      # Convert ir.Module to a string representation, unless the backend
      # explicitly flags the ability to handle a module directly (avoiding the
      # overhead of back and forth conversions).
      # TODO(slebedev): Change the backend.compile() to accept ir.Module.
      built_c: Any
      if getattr(backend, "needs_str_ir", True):
        built_c = mlir.module_to_bytecode(module)
      else:
        built_c = module
    
      if (options.executable_build_options.fdo_profile is not None
          and len(options.executable_build_options.fdo_profile)):
        logger.debug(
            "Compiling module %s with FDO profile of length %d",
            module_name,
            len(options.executable_build_options.fdo_profile),
        )
    
      try:
        # we use a separate function call to ensure that XLA compilation appears
        # separately in Python profiling results
        # TODO(dsuo): Simplify this logic once we delete _jax.CompileOnlyPyClient.
        if isinstance(backend, _jax.CompileOnlyPyClient):
          if host_callbacks:
            return backend.compile(
                built_c,
                executable_devices=executable_devices,  # type: ignore
                compile_options=options,
                host_callbacks=host_callbacks,  # type: ignore
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
          return backend.compile(
              built_c, executable_devices=executable_devices, compile_options=options)  # type: ignore
        else:
          if host_callbacks:
            return backend.compile_and_load(
                built_c,
                executable_devices=executable_devices,
                compile_options=options,
                host_callbacks=host_callbacks,
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
>         return backend.compile_and_load(
              built_c,
              executable_devices=executable_devices,
              compile_options=options,
          )
E         jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { approx_top_k.26_kernel }) }

jax/_src/compiler.py:378: XlaRuntimeError
----------------------------- Captured stderr call -----------------------------
E0924 14:32:37.274287    2105 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
E0924 14:32:37.277058    2104 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
E0924 14:32:37.286430    2105 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
E0924 14:32:37.290735    2103 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
_ ShapePolyHarnessesTest.test_harness_vmap_scatter_no_xla_unique_indices_shape_float32_5_6_7_scatterindices_0_1_2_3_updateshape_5_2_2_7_dimension_numbers_ScatterDimensionNumbers_update_window_dims_0_3_inserted_window_dims_1_scatter_dims_to_operand_dims_1_operand_batching_dims_scatter_indices_batching_dims_indicesaresorted_False_uniqueindices_True_mode_GatherScatterMode_FILL_OR_DROP_enablexla_False _
[gw2] linux -- Python 3.12.11 /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12

self = <tests.shape_poly_test.ShapePolyHarnessesTest testMethod=test_harness_vmap_scatter_no_xla_unique_indices_shape_float32...er_indices_batching_dims_indicesaresorted_False_uniqueindices_True_mode_GatherScatterMode_FILL_OR_DROP_enablexla_False>
harness = <tests.shape_poly_test.PolyHarness object at 0x7fff08784f80>

    @test_harnesses.parameterized(
        _flatten_harnesses(_POLY_SHAPE_TEST_HARNESSES),
        #one_containing="",
    )
    def test_harness(self, harness: PolyHarness):
      # We do not expect the associative scan error on TPUs
      if harness.expect_error == expect_error_associative_scan and jtu.test_device_matches(["tpu"]):
        harness.expect_error = None
    
      if harness.group_name == "schur" and not jtu.test_device_matches(["cpu"]):
        raise unittest.SkipTest("schur decomposition is only implemented on CPU.")
    
      if "fft_fft_type" in harness.fullname:
        if "nr_fft_lengths_2" in harness.fullname:
          raise unittest.SkipTest("native serialization with shape polymorphism not implemented for fft with non-constant fft_lengths on GPU and TPU")
    
      if harness.group_name == "vmap_eigh":
        raise unittest.SkipTest(
            "Should not compare eigendecompositions for equality directly"
            "because eigenvalues are sorted.")
    
      if harness.group_name == "vmap_tan":
        # Tan (b/274462307) require support for custom call stablehlo.tan.
        raise unittest.SkipTest(
            "native lowering with shape polymorphism requires additional StableHLO feature support")
    
      if (jtu.test_device_matches(["cpu", "gpu"]) and
          harness.fullname in [
              "cumsum_reduce_axis_poly", "cumprod_reduce_axis_poly",
              "cummin_reduce_axis_poly", "cummax_reduce_axis_poly",
              "cumlogsumexp_reduce_axis_poly",
              "jnp_insert_insert_constant", "jnp_insert_insert_poly",
              "jnp_nonzero_size_constant", "jnp_nonzero_size_poly"]):
        # Need associative scan reductions on CPU and GPU. On TPU we use the
        # reduce_window HLO, but on CPU and GPU (with axis size >= 32) we use
        # a recursive associative scan that we cannot express with shape
        # polymorphism.
        raise unittest.SkipTest(
            "native serialization with shape polymorphism not implemented for window_reductions on CPU and GPU")
    
      if harness.group_name == "vmap_conv_general_dilated":
        # https://github.com/openxla/stablehlo/issues/1268
        raise unittest.SkipTest("Need more dynamism for DynamicConvOp")
    
      if harness.group_name == "eig" and not jtu.test_device_matches(["cpu"]):
        raise unittest.SkipTest("JAX implements eig only on CPU.")
    
      if (harness.group_name in ("eigh", "svd") and
          not harness.polymorphic_shapes[0].endswith("...") and
          jtu.test_device_matches(["tpu"])):
        raise unittest.SkipTest(
            "Shape polymorphism for Eigh and Svd is only supported for batch dimensions on TPU.")
    
      config_flags = harness.override_jax_config_flags
      # Update this here rather than in harness object because vmap_random_gamma is derived
      # from test_harnesses.all_harnesses, which strips override_jax_config_flags.
      if "random_gamma" in harness.group_name:
        config_flags = {**config_flags, "jax_debug_key_reuse": False}
    
      # TPU precision is a little lower since we swap the order of matmul operands.
      if "cholesky" in harness.group_name and jtu.test_device_matches(["tpu"]):
        harness.tol = 5e-5
    
      with jtu.thread_local_config_context(**config_flags):
>       harness.run_test(self)

tests/shape_poly_test.py:3709: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/shape_poly_test.py:1336: in run_test
    res_jax_exported = exp.call(*args)
                       ^^^^^^^^^^^^^^^
jax/_src/export/_export.py:312: in call
    return call_exported(self)(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/export/_export.py:1334: in f_imported
    res_flat = f_flat(*args_flat)
               ^^^^^^^^^^^^^^^^^^
jax/_src/custom_derivatives.py:747: in __call__
    out_flat = custom_vjp_call_p.bind(flat_fun, flat_fwd, flat_bwd,
jax/_src/custom_derivatives.py:999: in bind
    return self._true_bind(*args, **params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:650: in _true_bind
    return self.bind_with_trace(prev_trace, args, params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/custom_derivatives.py:1003: in bind_with_trace
    return trace.process_custom_vjp_call(self, fun, fwd, bwd, tracers, **params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:1210: in process_custom_vjp_call
    return fun.call_wrapped(*tracers)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/linear_util.py:212: in call_wrapped
    return self.f_transformed(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/custom_derivatives.py:87: in _flatten_fun_nokwargs
    ans = f(*py_args)
          ^^^^^^^^^^^
jax/_src/custom_derivatives.py:757: in _check_primal_refs
    out = f(*args)
          ^^^^^^^^
jax/_src/linear_util.py:429: in _get_result_paths_thunk
    ans = _fun(*args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^
jax/_src/export/_export.py:1290: in f_flat
    return call_exported_p.bind(*args_flat, exported=exported)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:634: in bind
    return self._true_bind(*args, **params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:650: in _true_bind
    return self.bind_with_trace(prev_trace, args, params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:662: in bind_with_trace
    return trace.process_primitive(self, args, params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/core.py:1189: in process_primitive
    return primitive.impl(*args, **params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/export/_export.py:1410: in _call_exported_impl
    return dispatch.apply_primitive(call_exported_p, *args, exported=exported)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jax/_src/dispatch.py:90: in apply_primitive
    outs = fun(*args)
           ^^^^^^^^^^
jax/_src/pjit.py:268: in cache_miss
    executable, pgle_profiler, const_args) = _python_pjit_helper(
jax/_src/pjit.py:147: in _python_pjit_helper
    out_flat, compiled, profiler, const_args = _pjit_call_impl_python(
jax/_src/pjit.py:1758: in _pjit_call_impl_python
    compiled = computation.compile()
               ^^^^^^^^^^^^^^^^^^^^^
jax/_src/interpreters/pxla.py:2537: in compile
    executable = UnloadedMeshExecutable.from_hlo(
jax/_src/interpreters/pxla.py:3083: in from_hlo
    xla_executable = _cached_compilation(
jax/_src/interpreters/pxla.py:2864: in _cached_compilation
    xla_executable = compiler.compile_or_get_cached(
jax/_src/compiler.py:494: in compile_or_get_cached
    return _compile_and_write_cache(
jax/_src/compiler.py:762: in _compile_and_write_cache
    executable = backend_compile_and_load(
jax/_src/profiler.py:364: in wrapper
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
jax/_src/compiler.py:388: in backend_compile_and_load
    raise e
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <jaxlib._jax.Client object at 0x7fffc61d3030>
module = <jaxlib.mlir._mlir_libs._mlir.ir.Module object at 0x7ffe816bfc90>
executable_devices = (CpuDevice(id=0),)
options = <jaxlib._jax.CompileOptions object at 0x5555f8a2ba00>
host_callbacks = ()

    @profiler.annotate_function
    def backend_compile_and_load(
        backend: xc.Client,
        module: ir.Module,
        executable_devices: xc.DeviceList,
        options: xc.CompileOptions,
        host_callbacks: Sequence[Any],
    ) -> xc.LoadedExecutable:
      sym_name = module.operation.attributes['sym_name']
      module_name = ir.StringAttr(sym_name).value
      # Convert ir.Module to a string representation, unless the backend
      # explicitly flags the ability to handle a module directly (avoiding the
      # overhead of back and forth conversions).
      # TODO(slebedev): Change the backend.compile() to accept ir.Module.
      built_c: Any
      if getattr(backend, "needs_str_ir", True):
        built_c = mlir.module_to_bytecode(module)
      else:
        built_c = module
    
      if (options.executable_build_options.fdo_profile is not None
          and len(options.executable_build_options.fdo_profile)):
        logger.debug(
            "Compiling module %s with FDO profile of length %d",
            module_name,
            len(options.executable_build_options.fdo_profile),
        )
    
      try:
        # we use a separate function call to ensure that XLA compilation appears
        # separately in Python profiling results
        # TODO(dsuo): Simplify this logic once we delete _jax.CompileOnlyPyClient.
        if isinstance(backend, _jax.CompileOnlyPyClient):
          if host_callbacks:
            return backend.compile(
                built_c,
                executable_devices=executable_devices,  # type: ignore
                compile_options=options,
                host_callbacks=host_callbacks,  # type: ignore
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
          return backend.compile(
              built_c, executable_devices=executable_devices, compile_options=options)  # type: ignore
        else:
          if host_callbacks:
            return backend.compile_and_load(
                built_c,
                executable_devices=executable_devices,
                compile_options=options,
                host_callbacks=host_callbacks,
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
>         return backend.compile_and_load(
              built_c,
              executable_devices=executable_devices,
              compile_options=options,
          )
E         jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_1>, { bitcast_copy_fusion }) }

jax/_src/compiler.py:378: XlaRuntimeError
----------------------------- Captured stderr call -----------------------------
E0924 14:32:48.789683    2103 execution_engine.cc:54] LLVM compilation error: Cannot allocate memory
___________________________ tests/shape_poly_test.py ___________________________
[gw2] linux -- Python 3.12.11 /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12
worker 'gw2' crashed while running 'tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_vmap_scatter_no_xla_unique_indices_shape_float32_5_6_7_scatterindices_0_1_2_3_updateshape_5_2_2_7_dimension_numbers_ScatterDimensionNumbers_update_window_dims_0_3_inserted_window_dims_1_scatter_dims_to_operand_dims_1_operand_batching_dims_scatter_indices_batching_dims_indicesaresorted_False_uniqueindices_True_mode_GatherScatterMode_FILL_OR_DROP_enablexla_True'
=========================== short test summary info ============================
FAILED tests/random_lax_test.py::DistributionsTest::test_randint_narrow_int_bias0 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_12>, { broadcast_add_fusion.8 }) }
FAILED tests/random_lax_test.py::DistributionsTest::test_randint_narrow_int_bias1
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_gamma_threefry_partitionable - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_8>, { add.752_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_gamma_unsafe_rbg - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_14>, { convert_bitcast_fusion.6 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_uniform_error_unknown_evenness_threefry_non_partitionable - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_5>, { slice_bitcast_fusion.1 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_uniform_error_unknown_evenness_threefry_partitionable - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { broadcast_add_fusion.2 }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_uniform_even_1_threefry_non_partitionable - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_9>, { xor_xor_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_uniform_even_1_threefry_partitionable - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { lt.2_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_uniform_even_2_threefry_non_partitionable - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { call_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_random_uniform_even_2_threefry_partitionable - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { call_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_vmap_approx_top_k_large_False_max_True_op_bfloat16_32_ - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { approx_top_k.26_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_vmap_approx_top_k_large_True_max_False_op_bfloat16_16_256_ - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_3>, { slice_convert_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_vmap_approx_top_k_large_True_max_False_op_bfloat16_2048_ - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_1>, { convert.2_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_vmap_approx_top_k_large_True_max_True_op_bfloat16_16_256_ - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_3>, { slice_convert_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_vmap_approx_top_k_large_True_max_True_op_bfloat16_2048_ - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_2>, { approx_top_k.26_kernel }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_vmap_scatter_no_xla_unique_indices_shape_float32_5_6_7_scatterindices_0_1_2_3_updateshape_5_2_2_7_dimension_numbers_ScatterDimensionNumbers_update_window_dims_0_3_inserted_window_dims_1_scatter_dims_to_operand_dims_1_operand_batching_dims_scatter_indices_batching_dims_indicesaresorted_False_uniqueindices_True_mode_GatherScatterMode_FILL_OR_DROP_enablexla_False - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_1>, { bitcast_copy_fusion }) }
FAILED tests/shape_poly_test.py::ShapePolyHarnessesTest::test_harness_vmap_scatter_no_xla_unique_indices_shape_float32_5_6_7_scatterindices_0_1_2_3_updateshape_5_2_2_7_dimension_numbers_ScatterDimensionNumbers_update_window_dims_0_3_inserted_window_dims_1_scatter_dims_to_operand_dims_1_operand_batching_dims_scatter_indices_batching_dims_indicesaresorted_False_uniqueindices_True_mode_GatherScatterMode_FILL_OR_DROP_enablexla_True
========= 17 failed, 29943 passed, 20204 skipped in 2202.80s (0:36:42) =========
```
### Additional context

Built using nixbuild.net as my puny laptop would run out of memory before the tests could complete. See the build log [here](https://nixbuild.net/builds/4510890?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg1on-0gYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEKqpkwISJAgAEiC396I3mxFyykeE_dafPIIOlEgB5S9gqjj2vQ4osqfAyRpA9IMqKeljQHfOytOeZkmUPy6dFQ3vkbYpWYDq8eqyFiHWy_7h0RGVmqSpN2-JusURAuZvnP8DBa4pvP3xLUARCSIiCiDxNUBgGovDRQdo_M-xaZSjod5easHNSesUJRGNpkW29w==).

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.11 (Xantusia), 25.11.20250922.803b168`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/nnnq8i6xcxkaylj5zhsp36asnnr1n60x-source`
```
### Notify maintainers

@samuela

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445824
