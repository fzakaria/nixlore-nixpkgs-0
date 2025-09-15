From: "madprogrammer" <madprogrammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flashinfer: jit broken
Date: Mon, 15 Sep 2025 17:55:57 +0000
Message-ID: <443227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443227
X-GitHub-Login: madprogrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Observed when running `vllm`, flashinfer tries to compile `sampling_cuda.o` from `~/.cache/flashinfer`, but failed to find `-lcudart`:

```
(EngineCore_0 pid=4602) Process EngineCore_0:
(EngineCore_0 pid=4602) Traceback (most recent call last):
(EngineCore_0 pid=4602)   File "/nix/store/ig9nh82dlg5bigv9lvfrr3lc1knm710x-python3.12-flashinfer-0.3.1/lib/python3.12/site-packages/flashinfer/jit/cpp_ext.py", line 258, in run_ninja
(EngineCore_0 pid=4602)     subprocess.run(
(EngineCore_0 pid=4602)   File "/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/subprocess.py", line 571, in run
(EngineCore_0 pid=4602)     raise CalledProcessError(retcode, process.args,
(EngineCore_0 pid=4602) subprocess.CalledProcessError: Command '['ninja', '-v', '-C', '/home/sergey/.cache/flashinfer/89/cached_ops', '-f', '/home/sergey/.cache/flashinfer/89/cached_ops/sampling/build.ninja']' returned non-zero exit status 1.
(EngineCore_0 pid=4602) 
(EngineCore_0 pid=4602) The above exception was the direct cause of the following exception:
(EngineCore_0 pid=4602) 
(EngineCore_0 pid=4602) Traceback (most recent call last):
(EngineCore_0 pid=4602)   File "/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/multiprocessing/process.py", line 314, in _bootstrap
(EngineCore_0 pid=4602)     self.run()
(EngineCore_0 pid=4602)   File "/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/multiprocessing/process.py", line 108, in run
(EngineCore_0 pid=4602)     self._target(*self._args, **self._kwargs)
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 704, in run_engine_core
(EngineCore_0 pid=4602)     raise e
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 691, in run_engine_core
(EngineCore_0 pid=4602)     engine_core = EngineCoreProc(*args, **kwargs)
(EngineCore_0 pid=4602)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 492, in __init__
(EngineCore_0 pid=4602)     super().__init__(vllm_config, executor_class, log_stats,
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 89, in __init__
(EngineCore_0 pid=4602)     self._initialize_kv_caches(vllm_config)
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 179, in _initialize_kv_caches
(EngineCore_0 pid=4602)     self.model_executor.determine_available_memory())
(EngineCore_0 pid=4602)     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/executor/abstract.py", line 76, in determine_available_memory
(EngineCore_0 pid=4602)     output = self.collective_rpc("determine_available_memory")
(EngineCore_0 pid=4602)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/executor/uniproc_executor.py", line 58, in collective_rpc
(EngineCore_0 pid=4602)     answer = run_method(self.driver_worker, method, args, kwargs)
(EngineCore_0 pid=4602)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/utils/__init__.py", line 3007, in run_method
(EngineCore_0 pid=4602)     return func(*args, **kwargs)
(EngineCore_0 pid=4602)            ^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/bchpx1b88azw03dgnikagkpfv0b4xaf8-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/utils/_contextlib.py", line 120, in decorate_context
(EngineCore_0 pid=4602)     return func(*args, **kwargs)
(EngineCore_0 pid=4602)            ^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_worker.py", line 244, in determine_available_memory
(EngineCore_0 pid=4602)     self.model_runner.profile_run()
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_model_runner.py", line 2627, in profile_run
(EngineCore_0 pid=4602)     output = self._dummy_sampler_run(last_hidden_states)
(EngineCore_0 pid=4602)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/bchpx1b88azw03dgnikagkpfv0b4xaf8-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/utils/_contextlib.py", line 120, in decorate_context
(EngineCore_0 pid=4602)     return func(*args, **kwargs)
(EngineCore_0 pid=4602)            ^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_model_runner.py", line 2470, in _dummy_sampler_run
(EngineCore_0 pid=4602)     raise e
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_model_runner.py", line 2460, in _dummy_sampler_run
(EngineCore_0 pid=4602)     sampler_output = self.sampler(logits=logits,
(EngineCore_0 pid=4602)                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/bchpx1b88azw03dgnikagkpfv0b4xaf8-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1773, in _wrapped_call_impl
(EngineCore_0 pid=4602)     return self._call_impl(*args, **kwargs)
(EngineCore_0 pid=4602)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/bchpx1b88azw03dgnikagkpfv0b4xaf8-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1784, in _call_impl
(EngineCore_0 pid=4602)     return forward_call(*args, **kwargs)
(EngineCore_0 pid=4602)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/sample/sampler.py", line 68, in forward
(EngineCore_0 pid=4602)     sampled = self.sample(logits, sampling_metadata)
(EngineCore_0 pid=4602)               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/sample/sampler.py", line 135, in sample
(EngineCore_0 pid=4602)     random_sampled = self.topk_topp_sampler(
(EngineCore_0 pid=4602)                      ^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/bchpx1b88azw03dgnikagkpfv0b4xaf8-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1773, in _wrapped_call_impl
(EngineCore_0 pid=4602)     return self._call_impl(*args, **kwargs)
(EngineCore_0 pid=4602)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/bchpx1b88azw03dgnikagkpfv0b4xaf8-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1784, in _call_impl
(EngineCore_0 pid=4602)     return forward_call(*args, **kwargs)
(EngineCore_0 pid=4602)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/sample/ops/topk_topp_sampler.py", line 109, in forward_cuda
(EngineCore_0 pid=4602)     return flashinfer_sample(logits.contiguous(), k, p, generators)
(EngineCore_0 pid=4602)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/1p6qsd0wcmjj2462cazsv2isagng5g9i-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/sample/ops/topk_topp_sampler.py", line 295, in flashinfer_sample
(EngineCore_0 pid=4602)     next_token_ids = flashinfer.sampling.top_k_top_p_sampling_from_logits(
(EngineCore_0 pid=4602)                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/ig9nh82dlg5bigv9lvfrr3lc1knm710x-python3.12-flashinfer-0.3.1/lib/python3.12/site-packages/flashinfer/sampling.py", line 980, in top_k_top_p_sampling_from_logits
(EngineCore_0 pid=4602)     masked_logits = top_k_mask_logits(logits, top_k)
(EngineCore_0 pid=4602)                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/ig9nh82dlg5bigv9lvfrr3lc1knm710x-python3.12-flashinfer-0.3.1/lib/python3.12/site-packages/flashinfer/sampling.py", line 1300, in top_k_mask_logits
(EngineCore_0 pid=4602)     return get_sampling_module().top_k_mask_logits(
(EngineCore_0 pid=4602)            ^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/ig9nh82dlg5bigv9lvfrr3lc1knm710x-python3.12-flashinfer-0.3.1/lib/python3.12/site-packages/flashinfer/sampling.py", line 47, in get_sampling_module
(EngineCore_0 pid=4602)     module = gen_sampling_module().build_and_load()
(EngineCore_0 pid=4602)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=4602)   File "/nix/store/ig9nh82dlg5bigv9lvfrr3lc1knm710x-python3.12-flashinfer-0.3.1/lib/python3.12/site-packages/flashinfer/jit/core.py", line 160, in build_and_load
(EngineCore_0 pid=4602)     self.build(verbose, need_lock=False)
(EngineCore_0 pid=4602)   File "/nix/store/ig9nh82dlg5bigv9lvfrr3lc1knm710x-python3.12-flashinfer-0.3.1/lib/python3.12/site-packages/flashinfer/jit/core.py", line 140, in build
(EngineCore_0 pid=4602)     run_ninja(jit_env.FLASHINFER_JIT_DIR, self.ninja_path, verbose)
(EngineCore_0 pid=4602)   File "/nix/store/ig9nh82dlg5bigv9lvfrr3lc1knm710x-python3.12-flashinfer-0.3.1/lib/python3.12/site-packages/flashinfer/jit/cpp_ext.py", line 270, in run_ninja
(EngineCore_0 pid=4602)     raise RuntimeError(msg) from e
(EngineCore_0 pid=4602) RuntimeError: Ninja build failed. Ninja output:
(EngineCore_0 pid=4602) ninja: Entering directory `/home/sergey/.cache/flashinfer/89/cached_ops'
(EngineCore_0 pid=4602) [1/1] c++ sampling/sampling.cuda.o sampling/renorm.cuda.o sampling/flashinfer_sampling_ops.cuda.o -shared -L/nix/store/bchpx1b88azw03dgnikagkpfv0b4xaf8-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/lib -L/nix/store/aglaz7fmxmmppmdvkqg15fn4a3056zj2-cuda-merged-12.8/lib64 -lc10 -lc10_cuda -ltorch_cpu -ltorch_cuda -ltorch -lcudart -o sampling/sampling.so
(EngineCore_0 pid=4602) FAILED: [code=1] sampling/sampling.so 
(EngineCore_0 pid=4602) c++ sampling/sampling.cuda.o sampling/renorm.cuda.o sampling/flashinfer_sampling_ops.cuda.o -shared -L/nix/store/bchpx1b88azw03dgnikagkpfv0b4xaf8-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/lib -L/nix/store/aglaz7fmxmmppmdvkqg15fn4a3056zj2-cuda-merged-12.8/lib64 -lc10 -lc10_cuda -ltorch_cpu -ltorch_cuda -ltorch -lcudart -o sampling/sampling.so
(EngineCore_0 pid=4602) /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: cannot find -lcudart: No such file or directory
(EngineCore_0 pid=4602) collect2: error: ld returned 1 exit status
```

This happens because it tries to look in `/nix/store/aglaz7fmxmmppmdvkqg15fn4a3056zj2-cuda-merged-12.8/lib64` which doesn't exist (`/nix/store/aglaz7fmxmmppmdvkqg15fn4a3056zj2-cuda-merged-12.8/lib` does, however). 

This is in turn because of the following hardcoded `lib64` reference here:
https://github.com/flashinfer-ai/flashinfer/blob/52754a91660b32b6a60248f31cb587cc4b774ad1/flashinfer/jit/cpp_ext.py#L148



### Steps to reproduce

Try to compile `vllm` from `unstable` with cuda support, and then run `vllm serve`.

### Expected behaviour

`vllm serve` is working without VLLM_USE_FLASHINFER_SAMPLER=0

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.16.5-zen1, NixOS, 25.11 (Xantusia), 25.11.20250913.c23193b`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.5`
- channels(root): `"nixos-23.11"`
- nixpkgs: `/nix/store/lvwgkdy9nrki8qcrdsqnpfrk7562m1dc-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443227
