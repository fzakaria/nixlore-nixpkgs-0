From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: 3.3.1 -> 3.4.0
Date: Mon, 25 Aug 2025 06:47:11 +0000
Message-ID: <432046.c3219040918@nixpkgs.nixlore.dev>
In-Reply-To: <432046@nixpkgs.nixlore.dev>
References: <432046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432046#issuecomment-3219040918
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks torch.compile triton (maybe only on ROCm)!
>
> ```
> LoweringException: AttributeError: type object 'CompiledKernel' has no attribute 'launch_enter_hook'
> ```
>
> Reportedly triton 3.4 needs torch 2.8+
>
> Full error I'm hitting on a tiny modded-nanogpt train which occurs when it tries to autotune flex_attn after applying this upgrade:
>
> ```
> [rank5]:   File "/nix/store/9kyfz4iavk7afvyi6gr1i7mf9h6ak0k1-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/kernel/flex_attention.py", line 1565, in flex_attention
> [rank5]:     autotune_select_algorithm(
> [rank5]:     ~~~~~~~~~~~~~~~~~~~~~~~~~^
> [rank5]:         "flex_attention",
> [rank5]:         ^^^^^^^^^^^^^^^^^
> [rank5]:     ...<3 lines>...
> [rank5]:         input_gen_fns=input_gen_fns,
> [rank5]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> [rank5]:     ),
> [rank5]:     ^
> [rank5]:   File "/nix/store/9kyfz4iavk7afvyi6gr1i7mf9h6ak0k1-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/select_algorithm.py", line 2350, in autotune_select_algorithm
> [rank5]:     return _ALGORITHM_SELECTOR_CACHE(*args, **kwargs)
> [rank5]:   File "/nix/store/9kyfz4iavk7afvyi6gr1i7mf9h6ak0k1-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/select_algorithm.py", line 1985, in __call__
> [rank5]:     timings = do_autotuning(precompile_fn)
> [rank5]:   File "/nix/store/9kyfz4iavk7afvyi6gr1i7mf9h6ak0k1-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/select_algorithm.py", line 1913, in do_autotuning
> [rank5]:     timings = self.lookup(
> [rank5]:         choices,
> [rank5]:     ...<2 lines>...
> [rank5]:         autotune,
> [rank5]:     )
> [rank5]:   File "/nix/store/9kyfz4iavk7afvyi6gr1i7mf9h6ak0k1-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codecache.py", line 321, in lookup
> [rank5]:     timings = benchmark(choices)
> [rank5]:   File "/nix/store/9kyfz4iavk7afvyi6gr1i7mf9h6ak0k1-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/select_algorithm.py", line 1893, in autotune
> [rank5]:     return make_benchmark_fn()(choices)
> [rank5]:            ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
> [rank5]:   File "/nix/store/9kyfz4iavk7afvyi6gr1i7mf9h6ak0k1-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/select_algorithm.py", line 2084, in benchmark_in_current_process
> [rank5]:     choice.precompile()
> [rank5]:     ~~~~~~~~~~~~~~~~~^^
> [rank5]:   File "/nix/store/9kyfz4iavk7afvyi6gr1i7mf9h6ak0k1-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/select_algorithm.py", line 1357, in precompile
> [rank5]:     self.bmreq.precompile()
> [rank5]:     ~~~~~~~~~~~~~~~~~~~~~^^
> [rank5]:   File "/nix/store/9kyfz4iavk7afvyi6gr1i7mf9h6ak0k1-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/autotune_process.py", line 745, in precompile
> [rank5]:     getattr(mod, self.kernel_name).precompile()
> [rank5]:     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
> [rank5]:   File "/nix/store/9kyfz4iavk7afvyi6gr1i7mf9h6ak0k1-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 277, in precompile
> [rank5]:     self._make_launchers()
> [rank5]:     ~~~~~~~~~~~~~~~~~~~~^^
> [rank5]:   File "/nix/store/9kyfz4iavk7afvyi6gr1i7mf9h6ak0k1-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 434, in _make_launchers
> [rank5]:     launchers.append(result.make_launcher())
> [rank5]:                      ~~~~~~~~~~~~~~~~~~~~^^
> [rank5]:   File "/nix/store/9kyfz4iavk7afvyi6gr1i7mf9h6ak0k1-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 1153, in make_launcher
> [rank5]:     "launch_enter_hook": binary.__class__.launch_enter_hook,
> [rank5]:                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> [rank5]: torch._inductor.exc.InductorError: LoweringException: AttributeError: type object 'CompiledKernel' has no attribute 'launch_enter_hook'
> [rank5]:   target: flex_attention
> [rank5]:   args[0]: TensorBox(StorageBox(
> [rank5]:     ComputedBuffer(name='buf13', layout=FixedLayout('cuda:0', torch.bfloat16, size=[1, 32, 6144, 64], stride=[12582912, 393216, 64, 1]), data=Pointwise(device=device(type='cuda', index=0), dtype=torch.bfloat16, inner_fn=<function BaseView.make_loader.<locals>.loader at 0x7ffd6b2ca200>, ranges=[1, 32, 6144, 64]))
> [rank5]:   ))
> [rank5]:   args[1]: TensorBox(StorageBox(
> [rank5]:     ComputedBuffer(name='buf14', layout=FixedLayout('cuda:0', torch.bfloat16, size=[1, 32, 6144, 64], stride=[12582912, 393216, 64, 1]), data=Pointwise(device=device(type='cuda', index=0), dtype=torch.bfloat16, inner_fn=<function BaseView.make_loader.<locals>.loader at 0x7ffd6b2c85e0>, ranges=[1, 32, 6144, 64]))
> [rank5]:   ))
> [rank5]:   args[2]: TensorBox(StorageBox(
> [rank5]:     ComputedBuffer(name='buf15', layout=FixedLayout('cuda:0', torch.bfloat16, size=[1, 32, 6144, 64], stride=[12582912, 393216, 64, 1]), data=Pointwise(device=device(type='cuda', index=0), dtype=torch.bfloat16, inner_fn=<function ReinterpretView.make_loader.<locals>.loader at 0x7ffd6b2d4a40>, ranges=[1, 32, 6144, 64]))
> [rank5]:   ))
> [rank5]:   args[3]: Subgraph(name='sdpa_score0', graph_module=<lambda>(), graph=None)
> [rank5]:   args[4]: (6144, 6144, TensorBox(StorageBox(
> [rank5]:     InputBuffer(name='primals_7', layout=FixedLayout('cuda:0', torch.int32, size=[1, 1, 48], stride=[48, 48, 1]))
> [rank5]:   )), TensorBox(StorageBox(
> [rank5]:     InputBuffer(name='primals_6', layout=FixedLayout('cuda:0', torch.int32, size=[1, 1, 48, 48], stride=[2304, 2304, 48, 1]))
> ```
Thanks for reporting. I'm working on packaging `torch 2.8.0`, but I am not done yet:
#431973
