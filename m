From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.11.0 -> 0.11.2
Date: Thu, 23 Oct 2025 13:47:21 +0000
Message-ID: <454872.c3437120881@nixpkgs.nixlore.dev>
In-Reply-To: <454872@nixpkgs.nixlore.dev>
References: <454872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454872#issuecomment-3437120881
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Smoke test for CPU build
```bash
nix-shell --pure \
--include nixpkgs=https://github.com/daniel-fahey/nixpkgs/archive/update/python3Packages.vllm.tar.gz \
--packages python313Packages.vllm \
--run "VLLM_LOGGING_LEVEL=DEBUG vllm --version"
```
currently (https://github.com/NixOS/nixpkgs/commit/ac55394209e8988d196cade961cbea816e5dc177) shows a runtime crash
```console
DEBUG 10-23 15:04:52 [plugins/__init__.py:32] No plugins for group vllm.platform_plugins found.
DEBUG 10-23 15:04:52 [platforms/__init__.py:36] Checking if TPU platform is available.
DEBUG 10-23 15:04:52 [platforms/__init__.py:55] TPU platform is not available because: No module named 'libtpu'
DEBUG 10-23 15:04:52 [platforms/__init__.py:61] Checking if CUDA platform is available.
DEBUG 10-23 15:04:52 [platforms/__init__.py:88] Exception happens when checking CUDA platform: NVML Shared Library Not Found
DEBUG 10-23 15:04:52 [platforms/__init__.py:105] CUDA platform is not available because: NVML Shared Library Not Found
DEBUG 10-23 15:04:52 [platforms/__init__.py:112] Checking if ROCm platform is available.
DEBUG 10-23 15:04:52 [platforms/__init__.py:126] ROCm platform is not available because: No module named 'amdsmi'
DEBUG 10-23 15:04:52 [platforms/__init__.py:133] Checking if XPU platform is available.
DEBUG 10-23 15:04:52 [platforms/__init__.py:153] XPU platform is not available because: No module named 'intel_extension_for_pytorch'
DEBUG 10-23 15:04:52 [platforms/__init__.py:160] Checking if CPU platform is available.
DEBUG 10-23 15:04:52 [platforms/__init__.py:164] Confirmed CPU platform is available because vLLM is built with CPU.
DEBUG 10-23 15:04:52 [platforms/__init__.py:160] Checking if CPU platform is available.
DEBUG 10-23 15:04:52 [platforms/__init__.py:164] Confirmed CPU platform is available because vLLM is built with CPU.
INFO 10-23 15:04:52 [platforms/__init__.py:225] Automatically detected platform cpu.
INFO 10-23 15:04:52 [triton_utils/importing.py:44] Triton is installed but 0 active driver(s) found (expected 1). Disabling Triton to prevent runtime errors.
INFO 10-23 15:04:52 [triton_utils/importing.py:68] Triton not installed or not compatible; certain GPU-related functions will not be available.
/tmp/nix-shell-407262-2971307637/rc: line 3: 407308 Illegal instruction        (core dumped) VLLM_LOGGING_LEVEL=DEBUG vllm --version
```

The Triton `INFO`s could be red herrings; that they appear before the core dumping illegal instruction (SIGILL) is likely a coincidence. I'm debugging the core dump in GDB now.
