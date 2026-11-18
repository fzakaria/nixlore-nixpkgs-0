From: "mateowoetam" <mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.aotriton.x86_64-linux
Date: Wed, 18 Nov 2026 23:30:04 +0000
Message-ID: <590147.c6994727491@nixpkgs.nixlore.dev>
In-Reply-To: <590147@nixpkgs.nixlore.dev>
References: <590147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590147#issuecomment-6994727491
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

more details:
```
aotriton-0.12b> ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/2qqib1x1z84dy872lnyv7z1ccny73mmm-aotriton-0.12b.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/dg77fp3aqablvc8rw41msayd84sw3ql1-aotriton-0.12b-debug
         /nix/store/inyp1hyrajgg5aqbzi9nb3kqz8fb3i1j-aotriton-0.12b
       Last 25 log lines:
       >     do_compile(args)
       >     ~~~~~~~~~~^^^^^^
       >   File "/build/aotriton/v3python/compile.py", line 131, in do_compile
       >     ccinfo = triton.compile(src, target=target, options=opts.__dict__)
       >   File "/nix/store/2i32kf8z6712vd8dg9a68x8145cwkwjg-python3.14-triton-3.9.0/lib/python3.14/site-packages/triton/compiler/compiler.py", line 307, in compile
       >     module = src.make_ir(target, options, codegen_fns, module_map, context)
       >   File "/nix/store/2i32kf8z6712vd8dg9a68x8145cwkwjg-python3.14-triton-3.9.0/lib/python3.14/site-packages/triton/compiler/compiler.py", line 80, in make_ir
       >     return ast_to_ttir(self.fn, self, context=context, options=options, codegen_fns=codegen_fns,
       >                        module_map=module_map)
       > triton.compiler.errors.CompilationError: at 287:44:
       >                 # MQA / GQA has different K and V head offsets.
       >                 # Note: using If-then-else may trigger a compiler bug...
       >                 off_h_k = off_h_q // (Num_head_q // Num_head_k)
       >
       >                 # n_extra_tokens = 0
       >                 # if seqlen_k < BLOCK_N:
       >                 #     n_extra_tokens = BLOCK_N - seqlen_k
       >                 # elif seqlen_k % BLOCK_N:
       >                 #     n_extra_tokens = seqlen_k % BLOCK_N
       >
       >                 # Compute pointers for all the tensors used in this kernel.
       >                 q_ptrs0, q_ptrs1, q_ptrs2 = composed_ptrs(Q,
       >                                             ^
       > [10499/131113] Building CXX object v3src/CMakeFiles/aotriton_v2.dir/flash/aiter/mha_bwd.cc.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/2qqib1x1z84dy872lnyv7z1ccny73mmm-aotriton-0.12b.drv
```
` nix log /nix/store/2qqib1x1z84dy872lnyv7z1ccny73mmm-aotriton-0.12b.drv > aotriton.log`
[aotriton.log](https://github.com/user-attachments/files/35057576/aotriton.log)
