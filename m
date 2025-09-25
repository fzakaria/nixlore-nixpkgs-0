From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.jax (with CUDA)
Date: Thu, 25 Sep 2025 10:51:59 +0000
Message-ID: <445824.c3333383998@nixpkgs.nixlore.dev>
In-Reply-To: <445824@nixpkgs.nixlore.dev>
References: <445824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445824#issuecomment-3333383998
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it looks like nixbuild.net is also running out of memory:
>
> ```
> LLVM compilation error: Cannot allocate memory
> ```
Yeah thought so too, but nixbuild.net assigned [Build #4510890](https://nixbuild.net/builds/4510890?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg1on-0gYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEKqpkwISJAgAEiC396I3mxFyykeE_dafPIIOlEgB5S9gqjj2vQ4osqfAyRpA9IMqKeljQHfOytOeZkmUPy6dFQ3vkbYpWYDq8eqyFiHWy_7h0RGVmqSpN2-JusURAuZvnP8DBa4pvP3xLUARCSIiCiDxNUBgGovDRQdo_M-xaZSjod5easHNSesUJRGNpkW29w==) 46.27 GB of memory and saw peak usage of only 23.82 GB.

Just in case, I've just tried another time with manually adjusted [settings](https://docs.nixbuild.net/settings/#available-settings) to give builds 4 CPU and 100.0 GB RAM.

See [Build #4514901](https://nixbuild.net/builds/4514901?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg16uC0wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFENXIkwISJAgAEiDa--jkwmHwBZaIdPzkKTIMF-KVU02zpBadBOo-hgtM-hpAc6EGk8cv9VxQEtCdS_hLEGmjxTEN_xRmsadfnMwjxYiqSDT17mqyKLUSO0qEHKPWRTcLo7tZhwuqxX2pLD6JCyIiCiDJnWx2j5tEtnh5_SquFQLWP7efCxm5CInjGfPX5Lfj8A==), with the same first sign of failure before it crashed:
```console
......................................s...........F..........F.......... [ 85%]
............Fssssssssss..sssssssssssssss.sssssssssssssssssssssssssss.... [ 85%]
................ss..sss....ssss....s......F...ssss.s....[gw2] node down: Not properly terminated
```
...
```console
=========================== short test summary info ============================
FAILED tests/random_lax_test.py::DistributionsTest::testBall7 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_25>, { while.356_kernel }) }
FAILED tests/random_lax_test.py::DistributionsTest::testBall8 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_27>, { slice_bitcast_fusion.4 }) }
FAILED tests/random_lax_test.py::DistributionsTest::testBall9 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_16>, { broadcast.130_kernel }) }
FAILED tests/random_lax_test.py::DistributionsTest::testBetaSmallParameters - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_11>, { broadcast_add_fusion.1 }) }
FAILED tests/random_lax_test.py::DistributionsTest::testBinomialCornerCases
FAILED tests/svd_test.py::SvdTest::testSvdWithOnRankDeficientInputZeroColumns0 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_29>, { maximum_rsqrt_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithOnRankDeficientInputZeroColumns1 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_7>, { select_copy_fusion.1 }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithOnRankDeficientInputZeroColumns2 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_31>, { multiply_add_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithOnRankDeficientInputZeroColumns3 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_9>, { broadcast_maximum_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithRectangularInput0 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_8>, { bitcast_transpose_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithRectangularInput1 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { negate_complex_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithRectangularInput2 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { bitcast_concatenate_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithRectangularInput3 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_4>, { add.90_kernel }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithRectangularInput4 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { bitcast_concatenate_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithRectangularInput5 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { transpose_copy_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithRectangularInput6 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { convert_element_type.1_kernel }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithRectangularInput7 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { region_12.24 }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithRectangularInput8 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { bitcast_concatenate_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithRectangularInput9 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { bitcast_concatenate_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithSkinnyTallInput0 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_7>, { broadcast.40_kernel }) }
FAILED tests/svd_test.py::SvdTest::testSvdWithSkinnyTallInput1 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_19>, { broadcast_multiply_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdvals0 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { broadcast_select_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdvals1 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { broadcast_select_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdvals2 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { broadcast_select_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdvals3 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { broadcast_select_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdvals4 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { broadcast_select_fusion }) }
FAILED tests/svd_test.py::SvdTest::testSvdvals5 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { broadcast_select_fusion }) }
FAILED tests/third_party/scipy/line_search_test.py::TestLineSearch::test_line_search - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { broadcast_multiply_fusion }) }
FAILED tests/third_party/scipy/line_search_test.py::TestLineSearch::test_line_search_wolfe20 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { dot_general.1_kernel }) }
FAILED tests/third_party/scipy/line_search_test.py::TestLineSearch::test_line_search_wolfe21 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { dot_general.1_kernel }) }
FAILED tests/third_party/scipy/line_search_test.py::TestLineSearch::test_line_search_wolfe2_bounds - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { broadcast_multiply_fusion }) }
FAILED tests/third_party/scipy/line_search_test.py::TestLineSearch::test_scalar_search_wolfe20 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { mul.1_kernel }) }
FAILED tests/third_party/scipy/line_search_test.py::TestLineSearch::test_scalar_search_wolfe21 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { mul.1_kernel }) }
FAILED tests/third_party/scipy/line_search_test.py::TestLineSearch::test_scalar_search_wolfe22 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { mul.1_kernel }) }
FAILED tests/traceback_test.py::TracebackTest::testNoTracebacksIfDisabled - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { add.1_kernel }) }
FAILED tests/traceback_test.py::TracebackTest::testTracebacks - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_0>, { add.1_kernel }) }
FAILED tests/random_lax_test.py::DistributionsTest::testBinomialSample0 - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_19>, { iota_convert_fusion }) }
FAILED tests/random_lax_test.py::DistributionsTest::testBinomialSample1
========= 38 failed, 29922 passed, 20204 skipped in 1941.14s (0:32:21) =========
```
It had a peak memory use of just 25.66 GB.

Trying again with 8 CPU and 50 GB now.
