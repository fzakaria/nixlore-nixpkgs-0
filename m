From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinygrad: 0.12.0 -> 0.13.0
Date: Tue, 26 May 2026 01:06:06 +0000
Message-ID: <524124.c4538686171@nixpkgs.nixlore.dev>
In-Reply-To: <524124@nixpkgs.nixlore.dev>
References: <524124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524124#issuecomment-4538686171
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524124`
Commit: `5fb5979229b8b27d5fafcf9618f49a842ca9220d`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- exo
- python313Packages.tinygrad
- python314Packages.tinygrad

---

python313Packages.tinygrad
<pre>test/null/test_device.py::TestDevice::test_compiler_autodetect_fallback
test/null/test_device.py::TestDevice::test_env_online
test/null/test_device.py::TestDevice::test_env_overwrite_default_compiler
  /nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored in: &lt;function LLVMCompiler.__del__ at 0x7fff92f4db20&gt;

  Traceback (most recent call last):
    File &quot;/build/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/backend/test_schedule.py::TestSchedule::test_conv2d_fused_half - RuntimeError: DNNL does not support bf16/f16 backward on the platform with avx2_vnni_2
FAILED test/backend/test_schedule.py::TestSchedule::test_conv2d_half - RuntimeError: DNNL does not support bf16/f16 backward on the platform with avx2_vnni_2
= 2 failed, 4320 passed, 755 skipped, 40 xfailed, 32 warnings in 764.17s (0:12:44) =</pre>

python314Packages.tinygrad
<pre>test/null/test_device.py::TestDevice::test_compiler_autodetect_fallback
test/null/test_device.py::TestDevice::test_env_online
test/null/test_device.py::TestDevice::test_env_overwrite_default_compiler
  /nix/store/cm5a4s84qhm02lg47w2jgbwk3gg75s5s-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while calling deallocator &lt;function LLVMCompiler.__del__ at 0x7fff8e413110&gt;: None

  Traceback (most recent call last):
    File &quot;/build/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/amd/test_mockgpu_invalid.py::TestMockGPUInvalidInstruction::test_unsupported_instruction_raises - AssertionError: 9.602687851000155 not less than 9.0 : should exit immediately on emulator exception, took 9.6s
FAILED test/backend/test_schedule.py::TestSchedule::test_conv2d_fused_half - RuntimeError: DNNL does not support bf16/f16 backward on the platform with avx2_vnni_2
FAILED test/backend/test_schedule.py::TestSchedule::test_conv2d_half - RuntimeError: DNNL does not support bf16/f16 backward on the platform with avx2_vnni_2
= 3 failed, 4319 passed, 755 skipped, 40 xfailed, 32 warnings in 767.80s (0:12:47) =</pre>
