From: "Marven11" <Marven11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Thu, 23 Oct 2025 12:05:54 +0000
Message-ID: <450190.c3436576465@nixpkgs.nixlore.dev>
In-Reply-To: <450190@nixpkgs.nixlore.dev>
References: <450190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450190#issuecomment-3436576465
X-GitHub-Login: Marven11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `--cores 1`

Yes, even `--cores 2` eating up my 32G RAM. But good news is:

```shell
nix-build --pure https://github.com/NixOS/nixpkgs/archive/0b4defa2584313f3b781240b29d61f6f9f7e0df3.tar.gz --arg config '{ allowUnfree = true; cudaSupport = true; }' --attr vllm --cores 1
```

It builds.

```text
...
Check whether the following modules can be imported: vllm
/nix/store/jrr719v4m0byivkj642xpjzyfcxrwmqy-python3.12-vllm-0.11.0
```

But it still can't detect CUDA without `LD_LIBRARY_PATH`.

```text
VLLM_LOGGING_LEVEL=DEBUG result/bin/vllm 
/nix/store/hlkx4s2c98zs4kd5ln76qlijga5g74rq-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/cuda/__init__.py:63: FutureWarning: The pynvml package is deprecated. Please install nvidia-ml-py instead. If you did not install pynvml directly, please report this to the maintainers of the package that installed pynvml for you.
  import pynvml  # type: ignore[import]
DEBUG 10-23 19:58:25 [plugins/__init__.py:28] No plugins for group vllm.platform_plugins found.
DEBUG 10-23 19:58:25 [platforms/__init__.py:34] Checking if TPU platform is available.
DEBUG 10-23 19:58:25 [platforms/__init__.py:52] TPU platform is not available because: No module named 'libtpu'
DEBUG 10-23 19:58:25 [platforms/__init__.py:58] Checking if CUDA platform is available.
DEBUG 10-23 19:58:25 [platforms/__init__.py:82] Exception happens when checking CUDA platform: NVML Shared Library Not Found
DEBUG 10-23 19:58:25 [platforms/__init__.py:99] CUDA platform is not available because: NVML Shared Library Not Found
DEBUG 10-23 19:58:25 [platforms/__init__.py:106] Checking if ROCm platform is available.
DEBUG 10-23 19:58:25 [platforms/__init__.py:120] ROCm platform is not available because: No module named 'amdsmi'
DEBUG 10-23 19:58:25 [platforms/__init__.py:127] Checking if XPU platform is available.
DEBUG 10-23 19:58:25 [platforms/__init__.py:146] XPU platform is not available because: No module named 'intel_extension_for_pytorch'
DEBUG 10-23 19:58:25 [platforms/__init__.py:153] Checking if CPU platform is available.
INFO 10-23 19:58:25 [platforms/__init__.py:220] No platform detected, vLLM is running on UnspecifiedPlatform
```
