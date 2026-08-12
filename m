From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vllm: 0.26.0 -> 0.28.0
Date: Wed, 12 Aug 2026 04:00:35 +0000
Message-ID: <549327.c5262114079@nixpkgs.nixlore.dev>
In-Reply-To: <549327@nixpkgs.nixlore.dev>
References: <549327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549327#issuecomment-5262114079
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Thanks for maintaining this package!**

I first tried to test it with `rocmSupport=true` (downgrading to `0.26.0` because `0.27.1` does not build yet, and rebasing on `staging-next` to not have to rebuild the humongous `rocmPackages.rccl`), and it kinda worked… alas my Thinkpad T14 Gen1's GPU (Radeon Vega Series / Radeon Mobile Series) hangs right after launching `vllm`:
```console
$ nix -L shell --impure --expr 'let pkgs = import ./. { config.rocmSupport=true; }; in pkgs.vllm' -c \
  vllm serve Qwen/Qwen3-VL-4B-Instruct --max-model-len 4096 --gpu-memory-utilization 0.95 \
  --limit-mm-per-prompt '{"image": 0, "video": 0}'
[…]
HW Exception by GPU node-1 (Agent handle: 0x6496d24aeeb0) reason :GPU Hang
```
turning my screen black a few times during the flip of a second while the GPU is reset.
It's likely unrelated to `vllm`, as it's reminiscent of https://wiki.nixos.org/wiki/AMD_GPU#System_Hang_with_Vega_Graphics_(and_select_GPUs)

So I tried the CPU version instead, but to no avail:
```console
$ export VLLM_LOGGING_LEVEL=DEBUG
$ export VLLM_CPU_KVCACHE_SPACE=40
$ export VLLM_CPU_NUM_OF_RESERVED_CPU=1
$ vllm serve HuggingFaceH4/zephyr-7b-beta
DEBUG 08-12 05:41:01 [plugins/__init__.py:44] No plugins for group vllm.platform_plugins found.
DEBUG 08-12 05:41:01 [platforms/__init__.py:36] Checking if TPU platform is available.
DEBUG 08-12 05:41:01 [platforms/__init__.py:55] TPU platform is not available because: No module named 'libtpu'
DEBUG 08-12 05:41:01 [platforms/__init__.py:61] Checking if CUDA platform is available.
DEBUG 08-12 05:41:01 [platforms/__init__.py:88] Exception happens when checking CUDA platform: No module named 'pynvml'
DEBUG 08-12 05:41:01 [platforms/__init__.py:112] Checking if ROCm platform is available.
DEBUG 08-12 05:41:01 [platforms/__init__.py:126] ROCm platform is not available because: No module named 'amdsmi'
DEBUG 08-12 05:41:01 [platforms/__init__.py:133] Checking if XPU platform is available.
DEBUG 08-12 05:41:01 [platforms/__init__.py:164] Checking if CPU platform is available.
DEBUG 08-12 05:41:01 [platforms/__init__.py:250] No platform detected, vLLM is running on UnspecifiedPlatform
INFO 08-12 05:41:15 [triton_utils/importing.py:53] Triton is installed but 0 active driver(s) found (expected 1). Disabling Triton to prevent runtime errors.
INFO 08-12 05:41:15 [triton_utils/importing.py:88] Triton not installed or not compatible; certain GPU-related functions will not be available.
DEBUG 08-12 05:41:20 [entrypoints/.../utils/api_utils.py:166] Setting VLLM_WORKER_MULTIPROC_METHOD to 'spawn'
DEBUG 08-12 05:41:20 [plugins/__init__.py:52] Available plugins for group vllm.general_plugins:
DEBUG 08-12 05:41:20 [plugins/__init__.py:54] - lora_filesystem_resolver -> vllm.plugins.lora_resolvers.filesystem_resolver:register_filesystem_resolver
DEBUG 08-12 05:41:20 [plugins/__init__.py:54] - lora_hf_hub_resolver -> vllm.plugins.lora_resolvers.hf_hub_resolver:register_hf_hub_resolver
DEBUG 08-12 05:41:20 [plugins/__init__.py:57] All plugins in this group will be loaded. Set `VLLM_PLUGINS` to control which plugins to load.
Traceback (most recent call last):
  File "/nix/store/dish78xwkailqxhsmggipdcj5ip8839n-python3.13-vllm-0.26.0/bin/.vllm-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/dish78xwkailqxhsmggipdcj5ip8839n-python3.13-vllm-0.26.0/lib/python3.13/site-packages/vllm/entrypoints/cli/main.py", line 88, in main
    cmd.subparser_init(subparsers).set_defaults(dispatch_function=cmd.cmd)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
  File "/nix/store/dish78xwkailqxhsmggipdcj5ip8839n-python3.13-vllm-0.26.0/lib/python3.13/site-packages/vllm/entrypoints/cli/serve.py", line 164, in subparser_init
    serve_parser = make_arg_parser(serve_parser)
  File "/nix/store/dish78xwkailqxhsmggipdcj5ip8839n-python3.13-vllm-0.26.0/lib/python3.13/site-packages/vllm/entrypoints/openai/cli_args.py", line 381, in make_arg_parser
    parser = AsyncEngineArgs.add_cli_args(parser)
  File "/nix/store/dish78xwkailqxhsmggipdcj5ip8839n-python3.13-vllm-0.26.0/lib/python3.13/site-packages/vllm/engine/arg_utils.py", line 2735, in add_cli_args
    parser = EngineArgs.add_cli_args(parser)
  File "/nix/store/dish78xwkailqxhsmggipdcj5ip8839n-python3.13-vllm-0.26.0/lib/python3.13/site-packages/vllm/engine/arg_utils.py", line 1529, in add_cli_args
    vllm_kwargs = get_kwargs(VllmConfig)
  File "/nix/store/dish78xwkailqxhsmggipdcj5ip8839n-python3.13-vllm-0.26.0/lib/python3.13/site-packages/vllm/engine/arg_utils.py", line 413, in get_kwargs
    return copy.deepcopy(_compute_kwargs(cls))
                         ~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/dish78xwkailqxhsmggipdcj5ip8839n-python3.13-vllm-0.26.0/lib/python3.13/site-packages/vllm/engine/arg_utils.py", line 311, in _compute_kwargs
    default = default.default_factory()  # type: ignore[call-arg]
  File "/nix/store/p81xp7znxcsr407h2z65g034g5lsm766-python3.13-pydantic-2.13.4/lib/python3.13/site-packages/pydantic/_internal/_dataclasses.py", line 121, in __init__
    s.__pydantic_validator__.validate_python(ArgsKwargs(args, kwargs), self_instance=s)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dish78xwkailqxhsmggipdcj5ip8839n-python3.13-vllm-0.26.0/lib/python3.13/site-packages/vllm/config/device.py", line 56, in __post_init__
    raise RuntimeError(
    ...<3 lines>...
    )
RuntimeError: Failed to infer device type, please set the environment variable `VLLM_LOGGING_LEVEL=DEBUG` to turn on verbose logging to help debug the issue.
```
AFAIU `vllm` fails to match "cpu" in its version:
https://github.com/vllm-project/vllm/blob/1d2d83a07fd3180068917a031c28dcc83141d0be/vllm/platforms/__init__.py#L166

Strangely enough, `VLLM_TARGET_DEVICE` returns `'cuda'`, not `'cpu'` as I would have expected (but I'm a complete newbie at `vllm`).
```console
$ nix -L shell --impure --expr 'let pkgs = import ./. {}; in pkgs.python313.withPackages (ps: [ ps.vllm ])'
$ python
Python 3.13.15 (main, Aug  5 2026, 12:25:43) [GCC 15.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import vllm
>>> vllm.platforms.envs.VLLM_TARGET_DEVICE
'cuda'
>>> vllm.platforms.vllm_version_matches_substr("cpu")
False
```
