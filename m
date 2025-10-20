From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocmPackages.aotriton is failing on hydra due to ENOSPC
Date: Mon, 20 Oct 2025 20:41:51 +0000
Message-ID: <453992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453992
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>       (python3.withPackages (python-pkgs: [
>         python-pkgs.torchWithRocm
>       ]))
> ```
>
> leads to
>
> ```
> error: builder for '/nix/store/jrq9jpa3264dsw9bmhb6xc5hqnl9nb3l-aotriton-0.10b.drv' failed with exit code 1;
>        last 25 log lines:
>        >                                   ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
>        >   File "/nix/store/faw0gnf2wcr069agffynbwny13fqr9w1-python3.13-triton-3.4.0/lib/python3.13/site-packages/triton/runtime/cache.py", line 115, in put
>        >     f.write(data)
>        >     ~~~~~~~^^^^^^
>        > OSError: [Errno 28] No space left on device
>        > [47617/93921] cd /build/source/build/v3src && /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/bin/cmake -E env VIRTUAL_ENV=/build/source/aotriton-venv/ TRITON_CACHE_DIR=/build/source/build/triton-cache TRITON_F32_DEFAULT="ieee" /build/source/aotriton-venv//bin/python /build/source/v3python/compile.py /build/source/tritonsrc/flash.py --kernel_name bwd_kernel_dk_dv -o /build/source/build/v3src/flash/gpu_kernel_image.bwd_kernel_dk_dv/bwd_kernel_dk_dv-Sig-F__＊fp16@16_224_3_T_F_0__P__64_64__CO__wave3_warp4_stg1--Arch_gfx1200.hsaco -g 1,1,1 --num_warps 4 --num_stages 1 --waves_per_eu 3 --target gfx1200 --signature *fp16:16,\ *fp16:16,\ *fp16:16,\ *fp16:16,\ fp32,\ *fp16:16,\ *fp16:16,\ *fp16:16,\ *fp32:16,\ *fp32:16,\ u64:8,\ u64:8,\ u64:8,\ 1,\ u64:8,\ u64:8,\ u64:8,\ 1,\ u64:8,\ u64:8,\ u64:8,\ 1,\ 0,\ 0,\ 0,\ 1,\ u64:8,\ u64:8,\ u64:8,\ 1,\ u64:8,\ u64:8,\ u64:8,\ 1,\ u64:8,\ u64:8,\ u64:8,\ 1,\ i32,\ i32,\ *i32:16,\ *i32:16,\ i32,\ i32,\ i32,\ i32,\ fp32,\ *u64,\ *u64,\ u64,\ i32,\ i32,\ 64,\ 224,\ 64,\ 3,\ True,\ False,\ 0 --timeout 0
>        > FAILED: [code=1] v3src/flash/gpu_kernel_image.bwd_kernel_dk_dv/bwd_kernel_dk_dv-Sig-F__＊fp16@16_224_3_T_F_0__P__64_64__CO__wave3_warp4_stg1--Arch_gfx1200.hsaco /build/source/build/v3src/flash/gpu_kernel_image.bwd_kernel_dk_dv/bwd_kernel_dk_dv-Sig-F__＊fp16@16_224_3_T_F_0__P__64_64__CO__wave3_warp4_stg1--Arch_gfx1200.hsaco
>        > cd /build/source/build/v3src && /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/bin/cmake -E env VIRTUAL_ENV=/build/source/aotriton-venv/ TRITON_CACHE_DIR=/build/source/build/triton-cache TRITON_F32_DEFAULT="ieee" /build/source/aotriton-venv//bin/python /build/source/v3python/compile.py /build/source/tritonsrc/flash.py --kernel_name bwd_kernel_dk_dv -o /build/source/build/v3src/flash/gpu_kernel_image.bwd_kernel_dk_dv/bwd_kernel_dk_dv-Sig-F__＊fp16@16_224_3_T_F_0__P__64_64__CO__wave3_warp4_stg1--Arch_gfx1200.hsaco -g 1,1,1 --num_warps 4 --num_stages 1 --waves_per_eu 3 --target gfx1200 --signature *fp16:16,\ *fp16:16,\ *fp16:16,\ *fp16:16,\ fp32,\ *fp16:16,\ *fp16:16,\ *fp16:16,\ *fp32:16,\ *fp32:16,\ u64:8,\ u64:8,\ u64:8,\ 1,\ u64:8,\ u64:8,\ u64:8,\ 1,\ u64:8,\ u64:8,\ u64:8,\ 1,\ 0,\ 0,\ 0,\ 1,\ u64:8,\ u64:8,\ u64:8,\ 1,\ u64:8,\ u64:8,\ u64:8,\ 1,\ u64:8,\ u64:8,\ u64:8,\ 1,\ i32,\ i32,\ *i32:16,\ *i32:16,\ i32,\ i32,\ i32,\ i32,\ fp32,\ *u64,\ *u64,\ u64,\ i32,\ i32,\ 64,\ 224,\ 64,\ 3,\ True,\ False,\ 0 --timeout 0
>        > Traceback (most recent call last):
>        >   File "/build/source/v3python/compile.py", line 189, in <module>
>        >     main()
>        >     ~~~~^^
>        >   File "/build/source/v3python/compile.py", line 156, in main
>        >     do_compile(args)
>        >     ~~~~~~~~~~^^^^^^
>        >   File "/build/source/v3python/compile.py", line 130, in do_compile
>        >     ccinfo = triton.compile(src, target=target, options=opts.__dict__)
>        >   File "/nix/store/faw0gnf2wcr069agffynbwny13fqr9w1-python3.13-triton-3.4.0/lib/python3.13/site-packages/triton/compiler/compiler.py", line 371, in compile
>        >     metadata_group[ir_filename] = fn_cache_manager.put(next_module, ir_filename)
>        >                                   ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
>        >   File "/nix/store/faw0gnf2wcr069agffynbwny13fqr9w1-python3.13-triton-3.4.0/lib/python3.13/site-packages/triton/runtime/cache.py", line 115, in put
>        >     f.write(data)
>        >     ~~~~~~~^^^^^^
>        > OSError: [Errno 28] No space left on device
>        > ninja: build stopped: subcommand failed.
>        For full logs, run:
>          nix log /nix/store/jrq9jpa3264dsw9bmhb6xc5hqnl9nb3l-aotriton-0.10b.drv
>        note: build failure may have been caused by lack of free disk space
> ``` _Originally posted by @pshirshov in [#449880](https://github.com/NixOS/nixpkgs/issues/449880#issuecomment-3419972923)_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453992
