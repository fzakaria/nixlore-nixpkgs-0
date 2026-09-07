From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: 9967 -> 10798
Date: Mon, 07 Sep 2026 19:30:00 +0000
Message-ID: <547071.c5574902978@nixpkgs.nixlore.dev>
In-Reply-To: <547071@nixpkgs.nixlore.dev>
References: <547071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547071#issuecomment-5574902978
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547071 --checkout commit`
Commit: `3f1b396c9c73379f7d5c25c590b2ce201493b2d4`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- exo

  :x: 2 packages failed to build:

- python313Packages.tinygrad
- python314Packages.tinygrad

  :white_check_mark: 2 packages built:

- python313Packages.gguf
- python314Packages.gguf

---

python313Packages.tinygrad
<pre>test/null/test_device.py::TestDevice::test_env_online
  /nix/store/k2l40vanlji8zgz4m3idm4ydn71iwf2h-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored in: &lt;function LLVMCompiler.__del__ at 0x10fbabf60&gt;

  Traceback (most recent call last):
    File &quot;/nix/var/nix/b/184ibkzw5rzx49sb1mfay6r5qp/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/backend/test_dtype.py::TestFp8sConversions::test_float_to_fp8e4m3_extreme_values - AssertionError:
Items are not equal:
 ACTUAL: 127
 DESIRED: 126
= 1 failed, 4288 passed, 710 skipped, 36 xfailed, 36 warnings in 233.48s (0:03:53) =</pre>

python314Packages.tinygrad
<pre>
test/null/test_device.py::TestDevice::test_env_online
  /nix/store/nj5vivrxgivwzs9b9mdj10zj4vhqk4ff-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while calling deallocator &lt;function LLVMCompiler.__del__ at 0x10d771dd0&gt;: None

  Traceback (most recent call last):
    File &quot;/nix/var/nix/b/74p55vdyrgsgy85q80pw8l09zb/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/backend/test_dtype.py::TestFp8sConversions::test_float_to_fp8e4m3_extreme_values - AssertionError:
Items are not equal:
 ACTUAL: 127
 DESIRED: 126
= 1 failed, 4288 passed, 710 skipped, 36 xfailed, 36 warnings in 243.00s (0:04:03) =</pre>
