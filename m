From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: 9538 -> 9775
Date: Wed, 24 Jun 2026 18:36:43 +0000
Message-ID: <531839.c4792495511@nixpkgs.nixlore.dev>
In-Reply-To: <531839@nixpkgs.nixlore.dev>
References: <531839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531839#issuecomment-4792495511
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531839`
Commit: `60b67eaf9a3a8eb809f307b8085f9d10ca3f4d09`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- python314Packages.tinygrad

  :white_check_mark: 4 packages built:

- exo
- python313Packages.gguf
- python313Packages.tinygrad
- python314Packages.gguf

---

python314Packages.tinygrad
<pre>test/backend/test_ops.py::TestOps::test_minimum
  /nix/var/nix/b/7w0abacnzrra8v1l0bawira7sj/source/tinygrad/uop/ops.py:941: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    if self.op is Ops.XOR and s1_vmin == s1_vmax == -1 and isinstance(s0_vmin, int) and isinstance(s0_vmax, int): return ~s0_vmax, ~s0_vmin

test/null/test_device.py::TestDevice::test_env_online
  /nix/store/pv733r6pfddbax0d9gqw22m925cvr0jb-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while calling deallocator &lt;function LLVMCompiler.__del__ at 0x10c53ea30&gt;: None

  Traceback (most recent call last):
    File &quot;/nix/var/nix/b/7w0abacnzrra8v1l0bawira7sj/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/null/test_viz.py::TestCLI::test_flops - AssertionError: 23476983700 not greater than 60457564575
= 1 failed, 4290 passed, 710 skipped, 36 xfailed, 36 warnings in 847.92s (0:14:07) =</pre>
