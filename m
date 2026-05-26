From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinygrad: 0.12.0 -> 0.13.0
Date: Tue, 26 May 2026 07:12:00 +0000
Message-ID: <524124.c4541492785@nixpkgs.nixlore.dev>
In-Reply-To: <524124@nixpkgs.nixlore.dev>
References: <524124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524124#issuecomment-4541492785
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
>
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
>
> Command: `nixpkgs-review pr 524124` Commit: `5fb5979229b8b27d5fafcf9618f49a842ca9220d`
> ### `x86_64-linux`
> ❌ 3 packages failed to build:
>
>
> python313Packages.tinygrad
>
> test/null/test_device.py::TestDevice::test_compiler_autodetect_fallback
> test/null/test_device.py::TestDevice::test_env_online
> test/null/test_device.py::TestDevice::test_env_overwrite_default_compiler
>   /nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored in: <function LLVMCompiler.__del__ at 0x7fff92f4db20>
>
> Traceback (most recent call last):
> File "/build/source/tinygrad/runtime/support/compiler_cpu.py", line 72, in **del**
> llvm.LLVMDisposePassBuilderOptions(self.pbo)
> ^^^^^^^^
> AttributeError: 'CPULLVMCompiler' object has no attribute 'pbo'
>
> Enable tracemalloc to get traceback where the object was allocated.
> See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
> warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
>
> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
> =========================== short test summary info ============================
> FAILED test/backend/test_schedule.py::TestSchedule::test_conv2d_fused_half - RuntimeError: DNNL does not support bf16/f16 backward on the platform with avx2_vnni_2
> FAILED test/backend/test_schedule.py::TestSchedule::test_conv2d_half - RuntimeError: DNNL does not support bf16/f16 backward on the platform with avx2_vnni_2
> = 2 failed, 4320 passed, 755 skipped, 40 xfailed, 32 warnings in 764.17s (0:12:44) =
>
> python314Packages.tinygrad

Looks like a CPU feature mismatch. Maybe I should disable those tests.
