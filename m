From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: don't gzip deps tarball
Date: Sun, 08 Mar 2026 19:53:12 +0000
Message-ID: <497817.c4019867788@nixpkgs.nixlore.dev>
In-Reply-To: <497817@nixpkgs.nixlore.dev>
References: <497817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497817#issuecomment-4019867788
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497817`
Commit: `5517af77e556d859829722bf8a0a25ed34d5e1cb`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- envoy
- perf_data_converter
- pomerium
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- xla

  :white_check_mark: 26 packages built:

- anytype
- anytype-heart
- bant
- fcitx5-mozc
- fcitx5-mozc-ut
- mozc (ibus-engines.mozc)
- mozc-ut (ibus-engines.mozc-ut)
- protoc-gen-js
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- verible
- veridian

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- perf_data_converter
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.rlax
- python313Packages.rlax.dist

  :white_check_mark: 28 packages built:

- anytype
- anytype-heart
- bant
- envoy
- fcitx5-mozc
- fcitx5-mozc-ut
- mozc (ibus-engines.mozc)
- mozc-ut (ibus-engines.mozc-ut)
- pomerium
- protoc-gen-js
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- verible
- veridian

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- protoc-gen-js

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- protoc-gen-js
- verible

---

Error logs: `x86_64-linux`

perf_data_converter
<pre>                 from external/abseil-cpp~/absl/flags/reflection.h:29:
external/abseil-cpp~/absl/container/internal/container_memory.h: In function &#x27;void* absl::lts_20240116::container_internal::Allocate(Alloc*, size_t)&#x27;:
external/abseil-cpp~/absl/container/internal/container_memory.h:66:27: error: &#x27;uintptr_t&#x27; does not name a type [-Wtemplate-body]
   66 |   assert(reinterpret_cast&lt;uintptr_t&gt;(p) % Alignment == 0 &amp;&amp;
      |                           ^~~~~~~~~
external/abseil-cpp~/absl/container/internal/container_memory.h:31:1: note: &#x27;uintptr_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
   30 | #include &quot;absl/utility/utility.h&quot;
  +++ |+#include &lt;cstdint&gt;
   31 |
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 15.398s, Critical Path: 5.60s
INFO: 803 processes: 554 internal, 249 linux-sandbox.
ERROR: Build did NOT complete successfully
//src:intervalmap_test                                                NO STATUS
//src:perf_data_converter_test                                        NO STATUS
//src:perf_data_handler_test                                          NO STATUS
//src:perf_to_profile_lib_test                                  FAILED TO BUILD

Executed 0 out of 4 tests: 1 fails to build and 3 were skipped.
</pre>

python313Packages.distrax
<pre>distrax/_src/utils/conversion_test.py::AsFloatArrayTest::test_on_int_array9
  /build/source/distrax/_src/utils/conversion_test.py:166: UserWarning: Explicitly requested dtype uint64 requested in zeros is not available, and will be truncated to dtype uint32. To enable more dtypes, set the jax_enable_x64 configuration option or the JAX_ENABLE_X64 shell environment variable. See https://github.com/jax-ml/jax#current-gotchas for more.
    x = jnp.zeros([], dtype)

distrax/_src/utils/math_test.py::MathTest::test_multiply_no_nan_grads
  /build/source/distrax/_src/utils/math.py:75: DeprecationWarning: jax.core.get_aval is deprecated; use jax.typeof instead.
    primal_aval = jax_core.get_aval(primal_out)

distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_log_survival
  /build/source/distrax/_src/distributions/von_mises_test.py:329: RuntimeWarning: divide by zero encountered in log
    np.testing.assert_allclose(np.log(surv), logsurv, atol=1e-4, rtol=1e-4)

distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_log_cdf
  /build/source/distrax/_src/distributions/von_mises_test.py:320: RuntimeWarning: divide by zero encountered in log
    np.testing.assert_allclose(np.log(cdf), logcdf, atol=1e-4, rtol=1e-4)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED distrax/_src/bijectors/diag_plus_low_rank_linear_test.py::DiagPlusLowRankLinearTest::test_raises_on_invalid_input_shape - execnet.gateway_base.DumpError: can&#x27;t serialize &lt;class &#x27;method&#x27;&gt;
=== 1 failed, 5714 passed, 1025 skipped, 2772 warnings in 192.39s (0:03:12) ====</pre>

---

Error logs: `aarch64-linux`

perf_data_converter
<pre>                 from external/abseil-cpp~/absl/flags/reflection.h:29:
external/abseil-cpp~/absl/container/internal/container_memory.h: In function &#x27;void* absl::lts_20240116::container_internal::Allocate(Alloc*, size_t)&#x27;:
external/abseil-cpp~/absl/container/internal/container_memory.h:66:27: error: &#x27;uintptr_t&#x27; does not name a type [-Wtemplate-body]
   66 |   assert(reinterpret_cast&lt;uintptr_t&gt;(p) % Alignment == 0 &amp;&amp;
      |                           ^~~~~~~~~
external/abseil-cpp~/absl/container/internal/container_memory.h:31:1: note: &#x27;uintptr_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
   30 | #include &quot;absl/utility/utility.h&quot;
  +++ |+#include &lt;cstdint&gt;
   31 |
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 35.454s, Critical Path: 13.34s
INFO: 1568 processes: 644 internal, 924 linux-sandbox.
ERROR: Build did NOT complete successfully
//src:perf_data_handler_test                                          NO STATUS
//src:perf_to_profile_lib_test                                        NO STATUS
//src:perf_data_converter_test                                  FAILED TO BUILD
//src:intervalmap_test                                                   PASSED in 0.0s

Executed 1 out of 4 tests: 1 test passes, 1 fails to build and 2 were skipped.
</pre>

python313Packages.distrax
<pre>distrax/_src/utils/conversion_test.py::AsFloatArrayTest::test_on_invalid_array5
  /build/source/distrax/_src/utils/conversion_test.py:175: UserWarning: Explicitly requested dtype complex128 requested in zeros is not available, and will be truncated to dtype complex64. To enable more dtypes, set the jax_enable_x64 configuration option or the JAX_ENABLE_X64 shell environment variable. See https://github.com/jax-ml/jax#current-gotchas for more.
    x = jnp.zeros([], dtype)

distrax/_src/utils/math_test.py::MathTest::test_multiply_no_nan_grads
  /build/source/distrax/_src/utils/math.py:75: DeprecationWarning: jax.core.get_aval is deprecated; use jax.typeof instead.
    primal_aval = jax_core.get_aval(primal_out)

distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_log_cdf
  /build/source/distrax/_src/distributions/von_mises_test.py:320: RuntimeWarning: divide by zero encountered in log
    np.testing.assert_allclose(np.log(cdf), logcdf, atol=1e-4, rtol=1e-4)

distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_log_survival
  /build/source/distrax/_src/distributions/von_mises_test.py:329: RuntimeWarning: divide by zero encountered in log
    np.testing.assert_allclose(np.log(surv), logsurv, atol=1e-4, rtol=1e-4)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED distrax/_src/bijectors/diag_plus_low_rank_linear_test.py::DiagPlusLowRankLinearTest::test_raises_on_invalid_input_shape - execnet.gateway_base.DumpError: can&#x27;t serialize &lt;class &#x27;method&#x27;&gt;
=== 1 failed, 5714 passed, 1025 skipped, 2738 warnings in 174.54s (0:02:54) ====</pre>

---

Error logs: `x86_64-darwin`

protoc-gen-js
<pre>ERROR: /nix/var/nix/builds/nix-91507-2310355637/output/external/com_google_protobuf/third_party/utf8_range/BUILD.bazel:32:11: Compiling third_party/utf8_range/utf8_range.c failed: (Exit 1): cc_wrapper.sh failed: error executing CppCompile command (from target @@com_google_protobuf//third_party/utf8_range:utf8_range) external/local_config_cc/cc_wrapper.sh -U_FORTIFY_SOURCE -fstack-protector -Wall -Wthread-safety -Wself-assign -Wunused-but-set-parameter -Wno-free-nonheap-object -fcolor-diagnostics ... (remaining 61 arguments skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
In file included from external/com_google_protobuf/third_party/utf8_range/utf8_range.c:18:
external/com_google_protobuf/third_party/utf8_range/utf8_range.h:4:10: error: module com_google_protobuf//third_party/utf8_range:utf8_range does not depend on a module exporting &#x27;stddef.h&#x27;
    4 | #include &lt;stddef.h&gt;
      |          ^
external/com_google_protobuf/third_party/utf8_range/utf8_range.c:20:10: error: module com_google_protobuf//third_party/utf8_range:utf8_range does not depend on a module exporting &#x27;stddef.h&#x27;
   20 | #include &lt;stddef.h&gt;
      |          ^
external/com_google_protobuf/third_party/utf8_range/utf8_range.c:21:10: error: module com_google_protobuf//third_party/utf8_range:utf8_range does not depend on a module exporting &#x27;stdint.h&#x27;
   21 | #include &lt;stdint.h&gt;
      |          ^
3 errors generated.
Target //generator:protoc-gen-js failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 58.103s, Critical Path: 2.97s
INFO: 978 processes: 973 internal, 5 processwrapper-sandbox.
ERROR: Build did NOT complete successfully
</pre>

---

Error logs: `aarch64-darwin`

protoc-gen-js
<pre>ERROR: /nix/var/nix/builds/nix-43225-3324534883/output/external/com_google_protobuf/third_party/utf8_range/BUILD.bazel:32:11: Compiling third_party/utf8_range/utf8_range.c failed: (Exit 1): cc_wrapper.sh failed: error executing CppCompile command (from target @@com_google_protobuf//third_party/utf8_range:utf8_range) external/local_config_cc/cc_wrapper.sh -U_FORTIFY_SOURCE -fstack-protector -Wall -Wthread-safety -Wself-assign -Wunused-but-set-parameter -Wno-free-nonheap-object -fcolor-diagnostics ... (remaining 61 arguments skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
In file included from external/com_google_protobuf/third_party/utf8_range/utf8_range.c:18:
external/com_google_protobuf/third_party/utf8_range/utf8_range.h:4:10: error: module com_google_protobuf//third_party/utf8_range:utf8_range does not depend on a module exporting &#x27;stddef.h&#x27;
    4 | #include &lt;stddef.h&gt;
      |          ^
external/com_google_protobuf/third_party/utf8_range/utf8_range.c:20:10: error: module com_google_protobuf//third_party/utf8_range:utf8_range does not depend on a module exporting &#x27;stddef.h&#x27;
   20 | #include &lt;stddef.h&gt;
      |          ^
external/com_google_protobuf/third_party/utf8_range/utf8_range.c:21:10: error: module com_google_protobuf//third_party/utf8_range:utf8_range does not depend on a module exporting &#x27;stdint.h&#x27;
   21 | #include &lt;stdint.h&gt;
      |          ^
3 errors generated.
Target //generator:protoc-gen-js failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 4.686s, Critical Path: 0.49s
INFO: 1128 processes: 1123 internal, 5 processwrapper-sandbox.
ERROR: Build did NOT complete successfully
</pre>
