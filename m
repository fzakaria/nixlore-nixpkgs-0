From: "poly2it" <poly2it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Fri, 19 Sep 2025 14:35:02 +0000
Message-ID: <429117.c3312456342@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3312456342
X-GitHub-Login: poly2it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it doesn't run out of the box:
```
$ LD_LIBRARY_PATH=/run/opengl-driver/lib ./result/bin/vllm serve --port 36767
INFO 09-19 14:32:50 [__init__.py:241] Automatically detected platform cuda.
(APIServer pid=966901) INFO 09-19 14:32:52 [api_server.py:1805] vLLM API server version 0.10.1.1
(APIServer pid=966901) INFO 09-19 14:32:52 [utils.py:326] non-default args: {'port': 36767}
(APIServer pid=966901) INFO 09-19 14:32:57 [__init__.py:711] Resolved architecture: Qwen3ForCausalLM
(APIServer pid=966901) `torch_dtype` is deprecated! Use `dtype` instead!
(APIServer pid=966901) INFO 09-19 14:32:57 [__init__.py:1750] Using max model len 40960
(APIServer pid=966901) INFO 09-19 14:32:58 [scheduler.py:222] Chunked prefill is enabled with max_num_batched_tokens=2048.
INFO 09-19 14:33:02 [__init__.py:241] Automatically detected platform cuda.
(EngineCore_0 pid=966915) INFO 09-19 14:33:04 [core.py:636] Waiting for init message fromfront-end.
(EngineCore_0 pid=966915) INFO 09-19 14:33:04 [core.py:74] Initializing a V1 LLM engine (v0.10.1.1) with config: model='Qwen/Qwen3-0.6B', speculative_config=None, tokenizer='Qwen/Qwen3-0.6B', skip_tokenizer_init=False, tokenizer_mode=auto, revision=None, override_neuron_config={}, tokenizer_revision=None, trust_remote_code=False, dtype=torch.bfloat16, max_seq_len=40960, download_dir=None, load_format=auto, tensor_parallel_size=1, pipeline_parallel_size=1, disable_custom_all_reduce=False, quantization=None, enforce_eager=False, kv_cache_dtype=auto, device_config=cuda, decoding_config=DecodingConfig(backend='auto', disable_fallback=False, disable_any_whitespace=False, disable_additional_properties=False, reasoning_backend=''), observability_config=ObservabilityConfig(show_hidden_metrics_for_version=None, otlp_traces_endpoint=None, collect_detailed_traces=None), seed=0, served_model_name=Qwen/Qwen3-0.6B, enable_prefix_caching=True, chunked_prefill_enabled=True, use_async_output_proc=True, pooler_config=None, compilation_config={"level":3,"debug_dump_path":"","cache_dir":"","backend":"","custom_ops":[],"splitting_ops":["vllm.unified_attention","vllm.unified_attention_with_output","vllm.mamba_mixer2"],"use_inductor":true,"compile_sizes":[],"inductor_compile_config":{"enable_auto_functionalized_v2":false},"inductor_passes":{},"cudagraph_mode":1,"use_cudagraph":true,"cudagraph_num_of_warmups":1,"cudagraph_capture_sizes":[512,504,496,488,480,472,464,456,448,440,432,424,416,408,400,392,384,376,368,360,352,344,336,328,320,312,304,296,288,280,272,264,256,248,240,232,224,216,208,200,192,184,176,168,160,152,144,136,128,120,112,104,96,88,80,72,64,56,48,40,32,24,16,8,4,2,1],"cudagraph_copy_inputs":false,"full_cuda_graph":false,"pass_config":{},"max_capture_size":512,"local_cache_dir":null}
(EngineCore_0 pid=966915) W0919 14:33:04.513000 966915 torch/utils/cpp_extension.py:2425]TORCH_CUDA_ARCH_LIST is not set, all archs for visible cards are included for compilation.
(EngineCore_0 pid=966915) W0919 14:33:04.513000 966915 torch/utils/cpp_extension.py:2425]If this is not desired, please set os.environ['TORCH_CUDA_ARCH_LIST'] to specific architectures.
(EngineCore_0 pid=966915) /nix/store/4h2gn0pxwgd89lz1bc4g4ph92qf9pbzc-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/cuda/__init__.py:283: UserWarning:
(EngineCore_0 pid=966915)     Found GPU0 NVIDIA GeForce RTX 4090 which is of cuda capability 8.9.
(EngineCore_0 pid=966915)     Minimum and Maximum cuda capability supported by this version of PyTorch is
(EngineCore_0 pid=966915)     (12.0) - (12.0)
(EngineCore_0 pid=966915)
(EngineCore_0 pid=966915)   warnings.warn(
(EngineCore_0 pid=966915) /nix/store/4h2gn0pxwgd89lz1bc4g4ph92qf9pbzc-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/cuda/__init__.py:304: UserWarning:
(EngineCore_0 pid=966915)     Please install PyTorch with a following CUDA
(EngineCore_0 pid=966915)     configurations:  12.6 12.8 12.9 following instructions at
(EngineCore_0 pid=966915)     https://pytorch.org/get-started/locally/
(EngineCore_0 pid=966915)
(EngineCore_0 pid=966915)   warnings.warn(matched_cuda_warn.format(matched_arches))
(EngineCore_0 pid=966915) /nix/store/4h2gn0pxwgd89lz1bc4g4ph92qf9pbzc-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/cuda/__init__.py:283: UserWarning:
(EngineCore_0 pid=966915)     Found GPU1 NVIDIA GeForce RTX 4090 which is of cuda capability 8.9.
(EngineCore_0 pid=966915)     Minimum and Maximum cuda capability supported by this version of PyTorch is
(EngineCore_0 pid=966915)     (12.0) - (12.0)
(EngineCore_0 pid=966915)
(EngineCore_0 pid=966915)   warnings.warn(
(EngineCore_0 pid=966915) /nix/store/4h2gn0pxwgd89lz1bc4g4ph92qf9pbzc-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/cuda/__init__.py:283: UserWarning:
(EngineCore_0 pid=966915)     Found GPU2 NVIDIA GeForce RTX 4090 which is of cuda capability 8.9.
(EngineCore_0 pid=966915)     Minimum and Maximum cuda capability supported by this version of PyTorch is
(EngineCore_0 pid=966915)     (12.0) - (12.0)
(EngineCore_0 pid=966915)
(EngineCore_0 pid=966915)   warnings.warn(
(EngineCore_0 pid=966915) /nix/store/4h2gn0pxwgd89lz1bc4g4ph92qf9pbzc-python3.12-torch-2.8.0/lib/python3.12/site-packages/torch/cuda/__init__.py:326: UserWarning:
(EngineCore_0 pid=966915) NVIDIA GeForce RTX 4090 with CUDA capability sm_89 is not compatible with the current PyTorch installation.
(EngineCore_0 pid=966915) The current PyTorch install supports CUDA capabilities sm_120.
(EngineCore_0 pid=966915) If you want to use the NVIDIA GeForce RTX 4090 GPU with PyTorch, please check the instructions at https://pytorch.org/get-started/locally/
(EngineCore_0 pid=966915)
(EngineCore_0 pid=966915)   warnings.warn(
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700] EngineCore failed to start.
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700] Traceback (most recent call last):
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 691, in run_engine_core
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]     engine_core = EngineCoreProc(*args, **kwargs)
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 492, in __init__
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]     super().__init__(vllm_config, executor_class, log_stats,
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 80, in __init__
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]     self.model_executor = executor_class(vllm_config)
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/executor/executor_base.py", line 54, in __init__
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]     self._init_executor()
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/executor/uniproc_executor.py", line 48, in _init_executor
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]     self.collective_rpc("init_device")
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/executor/uniproc_executor.py", line 58, in collective_rpc
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]     answer = run_method(self.driver_worker, method, args, kwargs)
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/utils/__init__.py", line 3007, in run_method
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]     return func(*args, **kwargs)
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]            ^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/worker/worker_base.py", line 603, in init_device
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]     self.worker.init_device()  # type: ignore
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]     ^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_worker.py", line 167, in init_device
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]     current_platform.set_device(self.device)
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/platforms/cuda.py", line 84, in set_device
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]     _ = torch.zeros(1, device=device)
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700] torch.AcceleratorError: CUDAerror: no kernel image is available for execution on the device
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700] CUDA kernel errors might be asynchronously reported at some other API call, so the stacktrace below might be incorrect.
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700] For debugging consider passing CUDA_LAUNCH_BLOCKING=1
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700] Compile with `TORCH_USE_CUDA_DSA` to enable device-side assertions.
(EngineCore_0 pid=966915) ERROR 09-19 14:33:05 [core.py:700]
(EngineCore_0 pid=966915) Process EngineCore_0:
(EngineCore_0 pid=966915) Traceback (most recent call last):
(EngineCore_0 pid=966915)   File "/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/multiprocessing/process.py", line 314, in _bootstrap
(EngineCore_0 pid=966915)     self.run()
(EngineCore_0 pid=966915)   File "/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/multiprocessing/process.py", line 108, in run
(EngineCore_0 pid=966915)     self._target(*self._args, **self._kwargs)
(EngineCore_0 pid=966915)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 704, in run_engine_core
(EngineCore_0 pid=966915)     raise e
(EngineCore_0 pid=966915)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 691, in run_engine_core
(EngineCore_0 pid=966915)     engine_core = EngineCoreProc(*args, **kwargs)
(EngineCore_0 pid=966915)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=966915)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 492, in __init__
(EngineCore_0 pid=966915)     super().__init__(vllm_config, executor_class, log_stats,
(EngineCore_0 pid=966915)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 80, in __init__
(EngineCore_0 pid=966915)     self.model_executor = executor_class(vllm_config)
(EngineCore_0 pid=966915)                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=966915)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/executor/executor_base.py", line 54, in __init__
(EngineCore_0 pid=966915)     self._init_executor()
(EngineCore_0 pid=966915)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/executor/uniproc_executor.py", line 48, in_init_executor
(EngineCore_0 pid=966915)     self.collective_rpc("init_device")
(EngineCore_0 pid=966915)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/executor/uniproc_executor.py", line 58, incollective_rpc
(EngineCore_0 pid=966915)     answer = run_method(self.driver_worker, method, args, kwargs)
(EngineCore_0 pid=966915)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=966915)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/utils/__init__.py", line 3007, in run_method
(EngineCore_0 pid=966915)     return func(*args, **kwargs)
(EngineCore_0 pid=966915)            ^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=966915)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/worker/worker_base.py", line 603, in init_device
(EngineCore_0 pid=966915)     self.worker.init_device()  # type: ignore
(EngineCore_0 pid=966915)     ^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=966915)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_worker.py", line 167, in init_device
(EngineCore_0 pid=966915)     current_platform.set_device(self.device)
(EngineCore_0 pid=966915)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/platforms/cuda.py", line 84, in set_device
(EngineCore_0 pid=966915)     _ = torch.zeros(1, device=device)
(EngineCore_0 pid=966915)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_0 pid=966915) torch.AcceleratorError: CUDA error: no kernel image is available for execution on the device
(EngineCore_0 pid=966915) CUDA kernel errors might be asynchronously reported at some other API call, so the stacktrace below might be incorrect.
(EngineCore_0 pid=966915) For debugging consider passing CUDA_LAUNCH_BLOCKING=1
(EngineCore_0 pid=966915) Compile with `TORCH_USE_CUDA_DSA` to enable device-side assertions.
(EngineCore_0 pid=966915)
(APIServer pid=966901) Traceback (most recent call last):
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/bin/.vllm-wrapped", line 9, in <module>
(APIServer pid=966901)     sys.exit(main())
(APIServer pid=966901)              ^^^^^^
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/entrypoints/cli/main.py", line 54, in main
(APIServer pid=966901)     args.dispatch_function(args)
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/entrypoints/cli/serve.py", line 50, in cmd
(APIServer pid=966901)     uvloop.run(run_server(args))
(APIServer pid=966901)   File "/nix/store/5ym5v5drby3waf7rg1475azlh352p2i6-python3.12-uvloop-0.21.0/lib/python3.12/site-packages/uvloop/__init__.py", line 109, in run
(APIServer pid=966901)     return __asyncio.run(
(APIServer pid=966901)            ^^^^^^^^^^^^^^
(APIServer pid=966901)   File "/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/asyncio/runners.py", line 195, in run
(APIServer pid=966901)     return runner.run(main)
(APIServer pid=966901)            ^^^^^^^^^^^^^^^^
(APIServer pid=966901)   File "/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/asyncio/runners.py", line 118, in run
(APIServer pid=966901)     return self._loop.run_until_complete(task)
(APIServer pid=966901)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=966901)   File "uvloop/loop.pyx", line 1518, in uvloop.loop.Loop.run_until_complete
(APIServer pid=966901)   File "/nix/store/5ym5v5drby3waf7rg1475azlh352p2i6-python3.12-uvloop-0.21.0/lib/python3.12/site-packages/uvloop/__init__.py", line 61, in wrapper
(APIServer pid=966901)     return await main
(APIServer pid=966901)            ^^^^^^^^^^
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 1850,in run_server
(APIServer pid=966901)     await run_server_worker(listen_address, sock, args, **uvicorn_kwargs)
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 1870,in run_server_worker
(APIServer pid=966901)     async with build_async_engine_client(
(APIServer pid=966901)                ^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=966901)   File "/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/contextlib.py", line 210, in __aenter__
(APIServer pid=966901)     return await anext(self.gen)
(APIServer pid=966901)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 178, in build_async_engine_client
(APIServer pid=966901)     async with build_async_engine_client_from_engine_args(
(APIServer pid=966901)                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=966901)   File "/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/contextlib.py", line 210, in __aenter__
(APIServer pid=966901)     return await anext(self.gen)
(APIServer pid=966901)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 220, in build_async_engine_client_from_engine_args
(APIServer pid=966901)     async_llm = AsyncLLM.from_vllm_config(
(APIServer pid=966901)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/utils/__init__.py", line 1557, in inner
(APIServer pid=966901)     return fn(*args, **kwargs)
(APIServer pid=966901)            ^^^^^^^^^^^^^^^^^^^
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/async_llm.py", line 174, in from_vllm_config
(APIServer pid=966901)     return cls(
(APIServer pid=966901)            ^^^^
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/async_llm.py", line 120, in __init__
(APIServer pid=966901)     self.engine_core = EngineCoreClient.make_async_mp_client(
(APIServer pid=966901)                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 102, in make_async_mp_client
(APIServer pid=966901)     return AsyncMPClient(*client_args)
(APIServer pid=966901)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 767, in __init__
(APIServer pid=966901)     super().__init__(
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 446, in __init__
(APIServer pid=966901)     with launch_core_engines(vllm_config, executor_class,
(APIServer pid=966901)          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=966901)   File "/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/contextlib.py", line 144, in __exit__
(APIServer pid=966901)     next(self.gen)
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/utils.py", line 706, in launch_core_engines
(APIServer pid=966901)     wait_for_engine_startup(
(APIServer pid=966901)   File "/nix/store/y0k8c48kcqhap54dmr1zj4diyhl5p54r-python3.12-vllm-0.10.1.1/lib/python3.12/site-packages/vllm/v1/engine/utils.py", line 759, in wait_for_engine_startup
(APIServer pid=966901)     raise RuntimeError("Engine core initialization failed. "
(APIServer pid=966901) RuntimeError: Engine core initialization failed. See root cause above. Failed core proc(s): {}
```
