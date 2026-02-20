From: "Eoghanmc22" <Eoghanmc22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Fri, 20 Feb 2026 14:03:22 +0000
Message-ID: <487987.c3934982790@nixpkgs.nixlore.dev>
In-Reply-To: <487987@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#issuecomment-3934982790
X-GitHub-Login: Eoghanmc22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats strange that we get different errors, here are the logs i get when running qwen omni, and gpt-oss-20b

The error when i run qwen omni is seamingly related to the lack of rocm flash-attn

Error when running qwen omni
```
❯ VLLM_LOGGING_LEVEL=DEBUG vllm serve cyankiwi/Qwen3-Omni-30B-A3B-Instruct-AWQ-4bit
DEBUG 02-20 08:44:12 [plugins/__init__.py:35] No plugins for group vllm.platform_plugins found.
DEBUG 02-20 08:44:12 [platforms/__init__.py:36] Checking if TPU platform is available.
DEBUG 02-20 08:44:12 [platforms/__init__.py:55] TPU platform is not available because: No module named 'libtpu'
DEBUG 02-20 08:44:12 [platforms/__init__.py:61] Checking if CUDA platform is available.
DEBUG 02-20 08:44:12 [platforms/__init__.py:88] Exception happens when checking CUDA platform: No module named 'pynvml'
DEBUG 02-20 08:44:12 [platforms/__init__.py:112] Checking if ROCm platform is available.
DEBUG 02-20 08:44:12 [platforms/__init__.py:120] Confirmed ROCm platform is available.
DEBUG 02-20 08:44:12 [platforms/__init__.py:133] Checking if XPU platform is available.
DEBUG 02-20 08:44:12 [platforms/__init__.py:153] XPU platform is not available because: No module named 'intel_extension_for_pytorch'
DEBUG 02-20 08:44:12 [platforms/__init__.py:160] Checking if CPU platform is available.
DEBUG 02-20 08:44:12 [platforms/__init__.py:112] Checking if ROCm platform is available.
DEBUG 02-20 08:44:12 [platforms/__init__.py:120] Confirmed ROCm platform is available.
DEBUG 02-20 08:44:12 [platforms/__init__.py:225] Automatically detected platform rocm.
DEBUG 02-20 08:44:15 [utils/flashinfer.py:55] FlashInfer unavailable since package was not found
DEBUG 02-20 08:44:15 [utils/import_utils.py:74] Loading module triton_kernels from /nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/third_party/triton_kernels/__init__.py.
DEBUG 02-20 08:44:17 [entrypoints/utils.py:183] Setting VLLM_WORKER_MULTIPROC_METHOD to 'spawn'
DEBUG 02-20 08:44:17 [plugins/__init__.py:43] Available plugins for group vllm.general_plugins:
DEBUG 02-20 08:44:17 [plugins/__init__.py:45] - lora_filesystem_resolver -> vllm.plugins.lora_resolvers.filesystem_resolver:register_filesystem_resolver
DEBUG 02-20 08:44:17 [plugins/__init__.py:48] All plugins in this group will be loaded. Set `VLLM_PLUGINS` to control which plugins to load.
(APIServer pid=12763) INFO 02-20 08:44:17 [entrypoints/openai/api_server.py:1272] vLLM API server version 0.14.0
(APIServer pid=12763) INFO 02-20 08:44:17 [entrypoints/utils.py:263] non-default args: {'model_tag': 'cyankiwi/Qwen3-Omni-30B-A3B-Instruct-AWQ-4bit', 'model': 'cyankiwi/Qwen3-Omni-30B-A3B-Instruct-AWQ-4bit'}
(APIServer pid=12763) Unrecognized keys in `rope_scaling` for 'rope_type'='default': {'mrope_interleaved', 'mrope_section', 'interleaved'}
(APIServer pid=12763) Unrecognized keys in `rope_scaling` for 'rope_type'='default': {'mrope_section', 'interleaved'}
(APIServer pid=12763) DEBUG 02-20 08:44:18 [model_executor/models/registry.py:668] Cached model info file for class vllm.model_executor.models.qwen3_omni_moe_thinker.Qwen3OmniMoeThinkerForConditionalGeneration is stale
(APIServer pid=12763) DEBUG 02-20 08:44:18 [model_executor/models/registry.py:720] Cache model info for class vllm.model_executor.models.qwen3_omni_moe_thinker.Qwen3OmniMoeThinkerForConditionalGeneration miss. Loading model instead.
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] Error in inspecting model architecture 'Qwen3OmniMoeForConditionalGeneration'
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] Traceback (most recent call last):
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/model_executor/models/registry.py", line 1192, in _run_in_subprocess
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     returned.check_returncode()
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     ~~~~~~~~~~~~~~~~~~~~~~~~~^^
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/subprocess.py", line 508, in check_returncode
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     raise CalledProcessError(self.returncode, self.args, self.stdout,
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]                              self.stderr)
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] subprocess.CalledProcessError: Command '['/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13', '-m', 'vllm.model_executor.models.registry']' returned non-zero exit status 1.
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] 
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] The above exception was the direct cause of the following exception:
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] 
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] Traceback (most recent call last):
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/model_executor/models/registry.py", line 766, in _try_inspect_model_cls
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     return model.inspect_model_cls()
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]            ~~~~~~~~~~~~~~~~~~~~~~~^^
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/logging_utils/log_time.py", line 21, in _wrapper
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     result = func(*args, **kwargs)
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/model_executor/models/registry.py", line 727, in inspect_model_cls
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     mi = _run_in_subprocess(
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]         lambda: _ModelInfo.from_model_cls(self.load_model_cls())
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     )
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/model_executor/models/registry.py", line 1195, in _run_in_subprocess
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     raise RuntimeError(
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]         f"Error raised in subprocess:\n{returned.stderr.decode()}"
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     ) from e
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] RuntimeError: Error raised in subprocess:
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] <frozen runpy>:128: RuntimeWarning: 'vllm.model_executor.models.registry' found in sys.modules after import of package 'vllm.model_executor.models', but prior to execution of 'vllm.model_executor.models.registry'; this may result in unpredictable behaviour
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] Traceback (most recent call last):
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/v1/attention/backends/fa_utils.py", line 25, in <module>
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     from flash_attn import flash_attn_varlen_func  # noqa: F401
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] ModuleNotFoundError: No module named 'flash_attn'
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] 
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] The above exception was the direct cause of the following exception:
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] 
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] Traceback (most recent call last):
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "<frozen runpy>", line 198, in _run_module_as_main
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "<frozen runpy>", line 88, in _run_code
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/model_executor/models/registry.py", line 1218, in <module>
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     _run()
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     ~~~~^^
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/model_executor/models/registry.py", line 1211, in _run
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     result = fn()
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/model_executor/models/registry.py", line 728, in <lambda>
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     lambda: _ModelInfo.from_model_cls(self.load_model_cls())
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]                                       ~~~~~~~~~~~~~~~~~~~^^
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/model_executor/models/registry.py", line 741, in load_model_cls
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     mod = importlib.import_module(self.module_name)
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/importlib/__init__.py", line 88, in import_module
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     return _bootstrap._gcd_import(name[level:], package, level)
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_omni_moe_thinker.py", line 85, in <module>
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     from .qwen2_5_omni_thinker import (
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     ...<4 lines>...
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     )
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/model_executor/models/qwen2_5_omni_thinker.py", line 50, in <module>
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     from vllm.model_executor.models.qwen2_5_vl import (
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     ...<8 lines>...
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     )
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/model_executor/models/qwen2_5_vl.py", line 51, in <module>
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     from vllm.model_executor.layers.attention.mm_encoder_attention import MMEncoderAttention
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/model_executor/layers/attention/mm_encoder_attention.py", line 11, in <module>
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     from vllm.v1.attention.backends.fa_utils import get_flash_attn_version
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/v1/attention/backends/fa_utils.py", line 27, in <module>
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     raise ImportError(
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     ...<2 lines>...
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768]     ) from e
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] ImportError: Rocm platform requires upstream flash-attn to be installed. Please install flash-attn first.
(APIServer pid=12763) ERROR 02-20 08:44:23 [model_executor/models/registry.py:768] 
(APIServer pid=12763) Traceback (most recent call last):
(APIServer pid=12763)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/bin/.vllm-wrapped", line 9, in <module>
(APIServer pid=12763)     sys.exit(main())
(APIServer pid=12763)              ~~~~^^
(APIServer pid=12763)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/entrypoints/cli/main.py", line 73, in main
(APIServer pid=12763)     args.dispatch_function(args)
(APIServer pid=12763)     ~~~~~~~~~~~~~~~~~~~~~~^^^^^^
(APIServer pid=12763)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/entrypoints/cli/serve.py", line 60, in cmd
(APIServer pid=12763)     uvloop.run(run_server(args))
(APIServer pid=12763)     ~~~~~~~~~~^^^^^^^^^^^^^^^^^^
(APIServer pid=12763)   File "/nix/store/lndv95jznxxbk7b920pwh91d9kj96zz1-python3.13-uvloop-0.22.0/lib/python3.13/site-packages/uvloop/__init__.py", line 96, in run
(APIServer pid=12763)     return __asyncio.run(
(APIServer pid=12763)            ~~~~~~~~~~~~~^
(APIServer pid=12763)         wrapper(),
(APIServer pid=12763)         ^^^^^^^^^^
(APIServer pid=12763)     ...<2 lines>...
(APIServer pid=12763)         **run_kwargs
(APIServer pid=12763)         ^^^^^^^^^^^^
(APIServer pid=12763)     )
(APIServer pid=12763)     ^
(APIServer pid=12763)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/runners.py", line 195, in run
(APIServer pid=12763)     return runner.run(main)
(APIServer pid=12763)            ~~~~~~~~~~^^^^^^
(APIServer pid=12763)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/runners.py", line 118, in run
(APIServer pid=12763)     return self._loop.run_until_complete(task)
(APIServer pid=12763)            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
(APIServer pid=12763)   File "uvloop/loop.pyx", line 1518, in uvloop.loop.Loop.run_until_complete
(APIServer pid=12763)   File "/nix/store/lndv95jznxxbk7b920pwh91d9kj96zz1-python3.13-uvloop-0.22.0/lib/python3.13/site-packages/uvloop/__init__.py", line 48, in wrapper
(APIServer pid=12763)     return await main
(APIServer pid=12763)            ^^^^^^^^^^
(APIServer pid=12763)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/entrypoints/openai/api_server.py", line 1319, in run_server
(APIServer pid=12763)     await run_server_worker(listen_address, sock, args, **uvicorn_kwargs)
(APIServer pid=12763)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/entrypoints/openai/api_server.py", line 1338, in run_server_worker
(APIServer pid=12763)     async with build_async_engine_client(
(APIServer pid=12763)                ~~~~~~~~~~~~~~~~~~~~~~~~~^
(APIServer pid=12763)         args,
(APIServer pid=12763)         ^^^^^
(APIServer pid=12763)         client_config=client_config,
(APIServer pid=12763)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=12763)     ) as engine_client:
(APIServer pid=12763)     ^
(APIServer pid=12763)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/contextlib.py", line 214, in __aenter__
(APIServer pid=12763)     return await anext(self.gen)
(APIServer pid=12763)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=12763)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/entrypoints/openai/api_server.py", line 173, in build_async_engine_client
(APIServer pid=12763)     async with build_async_engine_client_from_engine_args(
(APIServer pid=12763)                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
(APIServer pid=12763)         engine_args,
(APIServer pid=12763)         ^^^^^^^^^^^^
(APIServer pid=12763)     ...<2 lines>...
(APIServer pid=12763)         client_config=client_config,
(APIServer pid=12763)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=12763)     ) as engine:
(APIServer pid=12763)     ^
(APIServer pid=12763)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/contextlib.py", line 214, in __aenter__
(APIServer pid=12763)     return await anext(self.gen)
(APIServer pid=12763)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=12763)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/entrypoints/openai/api_server.py", line 199, in build_async_engine_client_from_engine_args
(APIServer pid=12763)     vllm_config = engine_args.create_engine_config(usage_context=usage_context)
(APIServer pid=12763)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/engine/arg_utils.py", line 1369, in create_engine_config
(APIServer pid=12763)     model_config = self.create_model_config()
(APIServer pid=12763)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/engine/arg_utils.py", line 1223, in create_model_config
(APIServer pid=12763)     return ModelConfig(
(APIServer pid=12763)         model=self.model,
(APIServer pid=12763)     ...<49 lines>...
(APIServer pid=12763)         io_processor_plugin=self.io_processor_plugin,
(APIServer pid=12763)     )
(APIServer pid=12763)   File "/nix/store/rwrj30fyi13wq7mhy3nkmyhxcxfv3015-python3.13-pydantic-2.12.4/lib/python3.13/site-packages/pydantic/_internal/_dataclasses.py", line 121, in __init__
(APIServer pid=12763)     s.__pydantic_validator__.validate_python(ArgsKwargs(args, kwargs), self_instance=s)
(APIServer pid=12763)     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=12763) pydantic_core._pydantic_core.ValidationError: 1 validation error for ModelConfig
(APIServer pid=12763)   Value error, Model architectures ['Qwen3OmniMoeForConditionalGeneration'] failed to be inspected. Please check the logs for more details. [type=value_error, input_value=ArgsKwargs((), {'model': ...rocessor_plugin': None}), input_type=ArgsKwargs]
(APIServer pid=12763)     For further information visit https://errors.pydantic.dev/2.12/v/value_error
```
The error i get when running openai/gpt-oss-20b or Qwen/Qwen3-8B might be related to a lack of the "logitsprocs plugin" but im not sure this is the actual root cause

Error when running openai/gpt-oss-20b
```
❯ VLLM_LOGGING_LEVEL=DEBUG vllm serve openai/gpt-oss-20b
DEBUG 02-20 08:58:50 [plugins/__init__.py:35] No plugins for group vllm.platform_plugins found.
DEBUG 02-20 08:58:50 [platforms/__init__.py:36] Checking if TPU platform is available.
DEBUG 02-20 08:58:50 [platforms/__init__.py:55] TPU platform is not available because: No module named 'libtpu'
DEBUG 02-20 08:58:50 [platforms/__init__.py:61] Checking if CUDA platform is available.
DEBUG 02-20 08:58:50 [platforms/__init__.py:88] Exception happens when checking CUDA platform: No module named 'pynvml'
DEBUG 02-20 08:58:50 [platforms/__init__.py:112] Checking if ROCm platform is available.
DEBUG 02-20 08:58:50 [platforms/__init__.py:120] Confirmed ROCm platform is available.
DEBUG 02-20 08:58:50 [platforms/__init__.py:133] Checking if XPU platform is available.
DEBUG 02-20 08:58:50 [platforms/__init__.py:153] XPU platform is not available because: No module named 'intel_extension_for_pytorch'
DEBUG 02-20 08:58:50 [platforms/__init__.py:160] Checking if CPU platform is available.
DEBUG 02-20 08:58:50 [platforms/__init__.py:112] Checking if ROCm platform is available.
DEBUG 02-20 08:58:50 [platforms/__init__.py:120] Confirmed ROCm platform is available.
DEBUG 02-20 08:58:50 [platforms/__init__.py:225] Automatically detected platform rocm.
DEBUG 02-20 08:58:51 [utils/flashinfer.py:55] FlashInfer unavailable since package was not found
DEBUG 02-20 08:58:51 [utils/import_utils.py:74] Loading module triton_kernels from /nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/third_party/triton_kernels/__init__.py.
DEBUG 02-20 08:58:53 [entrypoints/utils.py:183] Setting VLLM_WORKER_MULTIPROC_METHOD to 'spawn'
DEBUG 02-20 08:58:53 [plugins/__init__.py:43] Available plugins for group vllm.general_plugins:
DEBUG 02-20 08:58:53 [plugins/__init__.py:45] - lora_filesystem_resolver -> vllm.plugins.lora_resolvers.filesystem_resolver:register_filesystem_resolver
DEBUG 02-20 08:58:53 [plugins/__init__.py:48] All plugins in this group will be loaded. Set `VLLM_PLUGINS` to control which plugins to load.
(APIServer pid=14461) INFO 02-20 08:58:53 [entrypoints/openai/api_server.py:1272] vLLM API server version 0.14.0
(APIServer pid=14461) INFO 02-20 08:58:53 [entrypoints/utils.py:263] non-default args: {'model_tag': 'openai/gpt-oss-20b', 'model': 'openai/gpt-oss-20b'}
(APIServer pid=14461) DEBUG 02-20 08:58:54 [model_executor/models/registry.py:713] Loaded model info for class vllm.model_executor.models.gpt_oss.GptOssForCausalLM from cache
(APIServer pid=14461) DEBUG 02-20 08:58:54 [logging_utils/log_time.py:29] Registry inspect model class: Elapsed time 0.0003438 secs
(APIServer pid=14461) INFO 02-20 08:58:54 [config/model.py:530] Resolved architecture: GptOssForCausalLM
Parse safetensors files: 100%|██████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 3/3 [00:00<00:00, 13.77it/s]
(APIServer pid=14461) INFO 02-20 08:58:54 [config/model.py:1545] Using max model len 131072
(APIServer pid=14461) DEBUG 02-20 08:58:54 [_ipex_ops.py:15] Import error msg: No module named 'intel_extension_for_pytorch'
(APIServer pid=14461) DEBUG 02-20 08:58:54 [config/model.py:1609] Generative models support chunked prefill.
(APIServer pid=14461) DEBUG 02-20 08:58:54 [config/model.py:1667] Generative models support prefix caching.
(APIServer pid=14461) DEBUG 02-20 08:58:54 [engine/arg_utils.py:1909] Enabling chunked prefill by default
(APIServer pid=14461) DEBUG 02-20 08:58:54 [engine/arg_utils.py:1939] Enabling prefix caching by default
(APIServer pid=14461) DEBUG 02-20 08:58:54 [engine/arg_utils.py:2017] Defaulting max_num_batched_tokens to 8192 for OPENAI_API_SERVER usage context.
(APIServer pid=14461) DEBUG 02-20 08:58:54 [engine/arg_utils.py:2027] Defaulting max_num_seqs to 1024 for OPENAI_API_SERVER usage context.
(APIServer pid=14461) DEBUG 02-20 08:58:54 [config/parallel.py:689] Disabled the custom all-reduce kernel because it is not supported on current platform.
(APIServer pid=14461) INFO 02-20 08:58:54 [config/scheduler.py:229] Chunked prefill is enabled with max_num_batched_tokens=8192.
(APIServer pid=14461) DEBUG 02-20 08:58:54 [config/parallel.py:689] Disabled the custom all-reduce kernel because it is not supported on current platform.
(APIServer pid=14461) INFO 02-20 08:58:54 [model_executor/models/config.py:314] Overriding max cuda graph capture size to 1024 for performance.
(APIServer pid=14461) INFO 02-20 08:58:54 [config/vllm.py:630] Asynchronous scheduling is enabled.
(APIServer pid=14461) INFO 02-20 08:58:54 [config/vllm.py:637] Disabling NCCL for DP synchronization when using async scheduling.
(APIServer pid=14461) DEBUG 02-20 08:58:54 [plugins/__init__.py:35] No plugins for group vllm.stat_logger_plugins found.
(APIServer pid=14461) DEBUG 02-20 08:58:54 [tokenizers/registry.py:64] Loading CachedHfTokenizer for tokenizer_mode='hf'
(APIServer pid=14461) DEBUG 02-20 08:58:55 [plugins/io_processors/__init__.py:33] No IOProcessor plugins requested by the model
DEBUG 02-20 08:58:56 [plugins/__init__.py:35] No plugins for group vllm.platform_plugins found.
DEBUG 02-20 08:58:56 [platforms/__init__.py:36] Checking if TPU platform is available.
DEBUG 02-20 08:58:56 [platforms/__init__.py:55] TPU platform is not available because: No module named 'libtpu'
DEBUG 02-20 08:58:56 [platforms/__init__.py:61] Checking if CUDA platform is available.
DEBUG 02-20 08:58:56 [platforms/__init__.py:88] Exception happens when checking CUDA platform: No module named 'pynvml'
DEBUG 02-20 08:58:56 [platforms/__init__.py:112] Checking if ROCm platform is available.
DEBUG 02-20 08:58:56 [platforms/__init__.py:120] Confirmed ROCm platform is available.
DEBUG 02-20 08:58:56 [platforms/__init__.py:133] Checking if XPU platform is available.
DEBUG 02-20 08:58:56 [platforms/__init__.py:153] XPU platform is not available because: No module named 'intel_extension_for_pytorch'
DEBUG 02-20 08:58:56 [platforms/__init__.py:160] Checking if CPU platform is available.
DEBUG 02-20 08:58:56 [platforms/__init__.py:112] Checking if ROCm platform is available.
DEBUG 02-20 08:58:56 [platforms/__init__.py:120] Confirmed ROCm platform is available.
DEBUG 02-20 08:58:56 [platforms/__init__.py:225] Automatically detected platform rocm.
DEBUG 02-20 08:58:58 [utils/flashinfer.py:55] FlashInfer unavailable since package was not found
DEBUG 02-20 08:58:58 [utils/import_utils.py:74] Loading module triton_kernels from /nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/third_party/triton_kernels/__init__.py.
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [v1/engine/core.py:862] Waiting for init message from front-end.
(APIServer pid=14461) DEBUG 02-20 08:59:00 [v1/engine/utils.py:1081] HELLO from local core engine process 0.
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [v1/engine/core.py:873] Received init message: EngineHandshakeMetadata(addresses=EngineZmqAddresses(inputs=['ipc:///tmp/656d33c4-066c-4fae-8052-1574f7fb3baa'], outputs=['ipc:///tmp/32e1d011-e8a5-4a14-a1ec-e2b1e0697a24'], coordinator_input=None, coordinator_output=None, frontend_stats_publish_address=None), parallel_config={})
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [v1/engine/core.py:677] Has DP Coordinator: False, stats publish address: None
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [plugins/__init__.py:43] Available plugins for group vllm.general_plugins:
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [plugins/__init__.py:45] - lora_filesystem_resolver -> vllm.plugins.lora_resolvers.filesystem_resolver:register_filesystem_resolver
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [plugins/__init__.py:48] All plugins in this group will be loaded. Set `VLLM_PLUGINS` to control which plugins to load.
(EngineCore_DP0 pid=14478) INFO 02-20 08:59:00 [v1/engine/core.py:97] Initializing a V1 LLM engine (v0.14.0) with config: model='openai/gpt-oss-20b', speculative_config=None, tokenizer='openai/gpt-oss-20b', skip_tokenizer_init=False, tokenizer_mode=auto, revision=None, tokenizer_revision=None, trust_remote_code=False, dtype=torch.bfloat16, max_seq_len=131072, download_dir=None, load_format=auto, tensor_parallel_size=1, pipeline_parallel_size=1, data_parallel_size=1, disable_custom_all_reduce=True, quantization=mxfp4, enforce_eager=False, enable_return_routed_experts=False, kv_cache_dtype=auto, device_config=cuda, structured_outputs_config=StructuredOutputsConfig(backend='auto', disable_fallback=False, disable_any_whitespace=False, disable_additional_properties=False, reasoning_parser='openai_gptoss', reasoning_parser_plugin='', enable_in_reasoning=False), observability_config=ObservabilityConfig(show_hidden_metrics_for_version=None, otlp_traces_endpoint=None, collect_detailed_traces=None, kv_cache_metrics=False, kv_cache_metrics_sample=0.01, cudagraph_metrics=False, enable_layerwise_nvtx_tracing=False, enable_mfu_metrics=False, enable_mm_processor_stats=False, enable_logging_iteration_details=False), seed=0, served_model_name=openai/gpt-oss-20b, enable_prefix_caching=True, enable_chunked_prefill=True, pooler_config=None, compilation_config={'level': None, 'mode': <CompilationMode.VLLM_COMPILE: 3>, 'debug_dump_path': None, 'cache_dir': '', 'compile_cache_save_format': 'binary', 'backend': 'inductor', 'custom_ops': ['none'], 'splitting_ops': ['vllm::unified_attention', 'vllm::unified_attention_with_output', 'vllm::unified_mla_attention', 'vllm::unified_mla_attention_with_output', 'vllm::mamba_mixer2', 'vllm::mamba_mixer', 'vllm::short_conv', 'vllm::linear_attention', 'vllm::plamo2_mamba_mixer', 'vllm::gdn_attention_core', 'vllm::kda_attention', 'vllm::sparse_attn_indexer'], 'compile_mm_encoder': False, 'compile_sizes': [], 'compile_ranges_split_points': [8192], 'inductor_compile_config': {'enable_auto_functionalized_v2': False, 'combo_kernels': True, 'benchmark_combo_kernel': True}, 'inductor_passes': {}, 'cudagraph_mode': <CUDAGraphMode.FULL_AND_PIECEWISE: (2, 1)>, 'cudagraph_num_of_warmups': 1, 'cudagraph_capture_sizes': [1, 2, 4, 8, 16, 24, 32, 40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120, 128, 136, 144, 152, 160, 168, 176, 184, 192, 200, 208, 216, 224, 232, 240, 248, 256, 272, 288, 304, 320, 336, 352, 368, 384, 400, 416, 432, 448, 464, 480, 496, 512, 528, 544, 560, 576, 592, 608, 624, 640, 656, 672, 688, 704, 720, 736, 752, 768, 784, 800, 816, 832, 848, 864, 880, 896, 912, 928, 944, 960, 976, 992, 1008, 1024], 'cudagraph_copy_inputs': False, 'cudagraph_specialize_lora': True, 'use_inductor_graph_partition': False, 'pass_config': {'fuse_norm_quant': False, 'fuse_act_quant': False, 'fuse_attn_quant': False, 'eliminate_noops': True, 'enable_sp': False, 'fuse_gemm_comms': False, 'fuse_allreduce_rms': False}, 'max_cudagraph_capture_size': 1024, 'dynamic_shapes_config': {'type': <DynamicShapesType.BACKED: 'backed'>, 'evaluate_guards': False, 'assume_32_bit_indexing': True}, 'local_cache_dir': None}
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [distributed/parallel_state.py:1172] world_size=1 rank=0 local_rank=0 distributed_init_method=tcp://172.24.150.24:47681 backend=nccl
(EngineCore_DP0 pid=14478) INFO 02-20 08:59:00 [distributed/parallel_state.py:1214] world_size=1 rank=0 local_rank=0 distributed_init_method=tcp://172.24.150.24:47681 backend=nccl
[Gloo] Rank 0 is connected to 0 peer ranks. Expected number of connected peer ranks is : 0
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [distributed/parallel_state.py:1258] Detected 1 nodes in the distributed environment
[Gloo] Rank 0 is connected to 0 peer ranks. Expected number of connected peer ranks is : 0
[Gloo] Rank 0 is connected to 0 peer ranks. Expected number of connected peer ranks is : 0
[Gloo] Rank 0 is connected to 0 peer ranks. Expected number of connected peer ranks is : 0
[Gloo] Rank 0 is connected to 0 peer ranks. Expected number of connected peer ranks is : 0
[Gloo] Rank 0 is connected to 0 peer ranks. Expected number of connected peer ranks is : 0
[Gloo] Rank 0 is connected to 0 peer ranks. Expected number of connected peer ranks is : 0
(EngineCore_DP0 pid=14478) INFO 02-20 08:59:00 [distributed/parallel_state.py:1425] rank 0 in world size 1 is assigned as DP rank 0, PP rank 0, PCP rank 0, TP rank 0, EP rank 0
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [v1/worker/gpu_worker.py:235] worker init memory snapshot: torch_peak=0.0GiB, free_memory=120.0GiB, total_memory=120.0GiB, cuda_memory=0.0GiB, torch_memory=0.0GiB, non_torch_memory=0.0GiB, timestamp=1771595940.4826198, auto_measure=True
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [v1/worker/gpu_worker.py:236] worker requested memory: 108.0GiB
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [compilation/decorators.py:202] Inferred dynamic dimensions for forward method of <class 'vllm.model_executor.models.deepseek_v2.DeepseekV2Model'>: ['input_ids', 'positions', 'intermediate_tensors', 'inputs_embeds']
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [compilation/decorators.py:202] Inferred dynamic dimensions for forward method of <class 'vllm.model_executor.models.llama.LlamaModel'>: ['input_ids', 'positions', 'intermediate_tensors', 'inputs_embeds']
(EngineCore_DP0 pid=14478) DEBUG 02-20 08:59:00 [v1/sample/logits_processor/__init__.py:63] No logitsprocs plugins installed (group vllm.logits_processors).
(APIServer pid=14461) Traceback (most recent call last):
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/bin/.vllm-wrapped", line 9, in <module>
(APIServer pid=14461)     sys.exit(main())
(APIServer pid=14461)              ~~~~^^
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/entrypoints/cli/main.py", line 73, in main
(APIServer pid=14461)     args.dispatch_function(args)
(APIServer pid=14461)     ~~~~~~~~~~~~~~~~~~~~~~^^^^^^
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/entrypoints/cli/serve.py", line 60, in cmd
(APIServer pid=14461)     uvloop.run(run_server(args))
(APIServer pid=14461)     ~~~~~~~~~~^^^^^^^^^^^^^^^^^^
(APIServer pid=14461)   File "/nix/store/lndv95jznxxbk7b920pwh91d9kj96zz1-python3.13-uvloop-0.22.0/lib/python3.13/site-packages/uvloop/__init__.py", line 96, in run
(APIServer pid=14461)     return __asyncio.run(
(APIServer pid=14461)            ~~~~~~~~~~~~~^
(APIServer pid=14461)         wrapper(),
(APIServer pid=14461)         ^^^^^^^^^^
(APIServer pid=14461)     ...<2 lines>...
(APIServer pid=14461)         **run_kwargs
(APIServer pid=14461)         ^^^^^^^^^^^^
(APIServer pid=14461)     )
(APIServer pid=14461)     ^
(APIServer pid=14461)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/runners.py", line 195, in run
(APIServer pid=14461)     return runner.run(main)
(APIServer pid=14461)            ~~~~~~~~~~^^^^^^
(APIServer pid=14461)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/runners.py", line 118, in run
(APIServer pid=14461)     return self._loop.run_until_complete(task)
(APIServer pid=14461)            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
(APIServer pid=14461)   File "uvloop/loop.pyx", line 1518, in uvloop.loop.Loop.run_until_complete
(APIServer pid=14461)   File "/nix/store/lndv95jznxxbk7b920pwh91d9kj96zz1-python3.13-uvloop-0.22.0/lib/python3.13/site-packages/uvloop/__init__.py", line 48, in wrapper
(APIServer pid=14461)     return await main
(APIServer pid=14461)            ^^^^^^^^^^
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/entrypoints/openai/api_server.py", line 1319, in run_server
(APIServer pid=14461)     await run_server_worker(listen_address, sock, args, **uvicorn_kwargs)
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/entrypoints/openai/api_server.py", line 1338, in run_server_worker
(APIServer pid=14461)     async with build_async_engine_client(
(APIServer pid=14461)                ~~~~~~~~~~~~~~~~~~~~~~~~~^
(APIServer pid=14461)         args,
(APIServer pid=14461)         ^^^^^
(APIServer pid=14461)         client_config=client_config,
(APIServer pid=14461)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=14461)     ) as engine_client:
(APIServer pid=14461)     ^
(APIServer pid=14461)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/contextlib.py", line 214, in __aenter__
(APIServer pid=14461)     return await anext(self.gen)
(APIServer pid=14461)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/entrypoints/openai/api_server.py", line 173, in build_async_engine_client
(APIServer pid=14461)     async with build_async_engine_client_from_engine_args(
(APIServer pid=14461)                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
(APIServer pid=14461)         engine_args,
(APIServer pid=14461)         ^^^^^^^^^^^^
(APIServer pid=14461)     ...<2 lines>...
(APIServer pid=14461)         client_config=client_config,
(APIServer pid=14461)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=14461)     ) as engine:
(APIServer pid=14461)     ^
(APIServer pid=14461)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/contextlib.py", line 214, in __aenter__
(APIServer pid=14461)     return await anext(self.gen)
(APIServer pid=14461)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/entrypoints/openai/api_server.py", line 214, in build_async_engine_client_from_engine_args
(APIServer pid=14461)     async_llm = AsyncLLM.from_vllm_config(
(APIServer pid=14461)         vllm_config=vllm_config,
(APIServer pid=14461)     ...<6 lines>...
(APIServer pid=14461)         client_index=client_index,
(APIServer pid=14461)     )
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/v1/engine/async_llm.py", line 205, in from_vllm_config
(APIServer pid=14461)     return cls(
(APIServer pid=14461)         vllm_config=vllm_config,
(APIServer pid=14461)     ...<9 lines>...
(APIServer pid=14461)         client_index=client_index,
(APIServer pid=14461)     )
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/v1/engine/async_llm.py", line 132, in __init__
(APIServer pid=14461)     self.engine_core = EngineCoreClient.make_async_mp_client(
(APIServer pid=14461)                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
(APIServer pid=14461)         vllm_config=vllm_config,
(APIServer pid=14461)         ^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=14461)     ...<4 lines>...
(APIServer pid=14461)         client_index=client_index,
(APIServer pid=14461)         ^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=14461)     )
(APIServer pid=14461)     ^
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/v1/engine/core_client.py", line 122, in make_async_mp_client
(APIServer pid=14461)     return AsyncMPClient(*client_args)
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/v1/engine/core_client.py", line 824, in __init__
(APIServer pid=14461)     super().__init__(
(APIServer pid=14461)     ~~~~~~~~~~~~~~~~^
(APIServer pid=14461)         asyncio_mode=True,
(APIServer pid=14461)         ^^^^^^^^^^^^^^^^^^
(APIServer pid=14461)     ...<3 lines>...
(APIServer pid=14461)         client_addresses=client_addresses,
(APIServer pid=14461)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=14461)     )
(APIServer pid=14461)     ^
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/v1/engine/core_client.py", line 479, in __init__
(APIServer pid=14461)     with launch_core_engines(vllm_config, executor_class, log_stats) as (
(APIServer pid=14461)          ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=14461)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/contextlib.py", line 148, in __exit__
(APIServer pid=14461)     next(self.gen)
(APIServer pid=14461)     ~~~~^^^^^^^^^^
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/v1/engine/utils.py", line 921, in launch_core_engines
(APIServer pid=14461)     wait_for_engine_startup(
(APIServer pid=14461)     ~~~~~~~~~~~~~~~~~~~~~~~^
(APIServer pid=14461)         handshake_socket,
(APIServer pid=14461)         ^^^^^^^^^^^^^^^^^
(APIServer pid=14461)     ...<6 lines>...
(APIServer pid=14461)         coordinator.proc if coordinator else None,
(APIServer pid=14461)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=14461)     )
(APIServer pid=14461)     ^
(APIServer pid=14461)   File "/nix/store/9x1vdfrw88kn48s6plfd7bp0j213a4m9-python3.13-vllm-0.14.0/lib/python3.13/site-packages/vllm/v1/engine/utils.py", line 980, in wait_for_engine_startup
(APIServer pid=14461)     raise RuntimeError(
(APIServer pid=14461)     ...<3 lines>...
(APIServer pid=14461)     )
(APIServer pid=14461) RuntimeError: Engine core initialization failed. See root cause above. Failed core proc(s): {}
```
The logs get when running Qwen/Qwen3-8B are basically the same as running gpt-oss-20b

let me know if any more information would be helpful
