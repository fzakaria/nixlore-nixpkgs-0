From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: init at 2.12
Date: Mon, 06 Apr 2026 23:35:15 +0000
Message-ID: <473703.rc3042182080@nixpkgs.nixlore.dev>
In-Reply-To: <473703.rc3042060886@nixpkgs.nixlore.dev>
References: <473703@nixpkgs.nixlore.dev> <473703.rc3042060886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473703#discussion_r3042182080
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
> @@ -0,0 +1,272 @@
> [...]
> +  ++ optionals withPytorch [
> +    torch
> +  ];
> +  dontUseCmakeConfigure = true;
> +
> +  nativeBuildInputs = [
> +    autoAddDriverRunpath
> +    autoPatchelfHook

Yes, at least when `withNvhsmem` is on:
```
❯ ldd result/lib/python3.13/site-packages/transformer_engine/libtransformer_engine.so
        linux-vdso.so.1 (0x00007f1b7ab90000)
        libcublas.so.12 => /nix/store/8nyfi4c5jwni5vvpdqzgcilvsg0w65fi-cuda12.9-libcublas-12.9.1.4-lib/lib/libcublas.so.12 (0x00007f1b6d800000)
        libcudart.so.12 => /nix/store/bc22kgf90sy0av138fbnbanxx0iaw3ar-cuda12.9-cuda_cudart-12.9.79/lib/libcudart.so.12 (0x00007f1b6d400000)
        libcudnn.so.9 => /nix/store/4ky9444nyx6mr9cw9rkfifgqh1mwjhsy-cuda12.9-cudnn-9.13.0.50-lib/lib/libcudnn.so.9 (0x00007f1b6d000000)
        libcudnn_graph.so.9 => /nix/store/4ky9444nyx6mr9cw9rkfifgqh1mwjhsy-cuda12.9-cudnn-9.13.0.50-lib/lib/libcudnn_graph.so.9 (0x00007f1b6c800000)
        libcudnn_engines_runtime_compiled.so.9 => /nix/store/4ky9444nyx6mr9cw9rkfifgqh1mwjhsy-cuda12.9-cudnn-9.13.0.50-lib/lib/libcudnn_engines_runtime_compiled.so.9 (0x00007f1b6a600000)
        libcudnn_ops.so.9 => /nix/store/4ky9444nyx6mr9cw9rkfifgqh1mwjhsy-cuda12.9-cudnn-9.13.0.50-lib/lib/libcudnn_ops.so.9 (0x00007f1b63c00000)
        libcudnn_cnn.so.9 => /nix/store/4ky9444nyx6mr9cw9rkfifgqh1mwjhsy-cuda12.9-cudnn-9.13.0.50-lib/lib/libcudnn_cnn.so.9 (0x00007f1b63600000)
        libcudnn_adv.so.9 => /nix/store/4ky9444nyx6mr9cw9rkfifgqh1mwjhsy-cuda12.9-cudnn-9.13.0.50-lib/lib/libcudnn_adv.so.9 (0x00007f1b52e00000)
        libcudnn_engines_precompiled.so.9 => /nix/store/4ky9444nyx6mr9cw9rkfifgqh1mwjhsy-cuda12.9-cudnn-9.13.0.50-lib/lib/libcudnn_engines_precompiled.so.9 (0x00007f1b34c00000)
        libcudnn_heuristic.so.9 => /nix/store/4ky9444nyx6mr9cw9rkfifgqh1mwjhsy-cuda12.9-cudnn-9.13.0.50-lib/lib/libcudnn_heuristic.so.9 (0x00007f1b31200000)
        libcublasLt.so.12 => /nix/store/8nyfi4c5jwni5vvpdqzgcilvsg0w65fi-cuda12.9-libcublas-12.9.1.4-lib/lib/libcublasLt.so.12 (0x00007f1afee00000)
        libnvshmem_host.so.3 => not found
        libnvidia-ml.so.1 => not found
        libcuda.so.1 => not found
        libdl.so.2 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libdl.so.2 (0x00007f1b73f5b000)
        librt.so.1 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/librt.so.1 (0x00007f1b73f56000)
        libpthread.so.0 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libpthread.so.0 (0x00007f1b73f51000)
        libm.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libm.so.6 (0x00007f1b6d708000)
        libgcc_s.so.1 => /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib/libgcc_s.so.1 (0x00007f1b73f22000)
        libc.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 (0x00007f1afebf5000)
        /nix/store/km4g87jxsqxvcq344ncyb8h1i6f3cqxh-glibc-2.40-218/lib64/ld-linux-x86-64.so.2 (0x00007f1b7ab92000)
        libstdc++.so.6 => /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib/libstdc++.so.6 (0x00007f1afe973000)
        libz.so.1 => /nix/store/2kdz3m7ic8w226pcvkz1dlg169v91p6a-zlib-1.3.2/lib/libz.so.1 (0x00007f1b73f03000)
```
-> `        libnvshmem_host.so.3 => not found`
