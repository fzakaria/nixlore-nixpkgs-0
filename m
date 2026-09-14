From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: add web assembly engines
Date: Mon, 14 Sep 2026 08:11:16 +0000
Message-ID: <562695.rc4003302642@nixpkgs.nixlore.dev>
In-Reply-To: <562695.rc4002693557@nixpkgs.nixlore.dev>
References: <562695@nixpkgs.nixlore.dev> <562695.rc4002693557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562695#discussion_r4003302642
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
> @@ -80,17 +88,44 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ];
>  
>    enableParallelBuilding = true;
>    strictDeps = true;
>  
>    env = {
> -    NIX_LDFLAGS = "-lcriu";
> +    NIX_LDFLAGS = "-lcriu" + lib.optionalString withWamr " -liwasm";

Yes, it's needed. It's an upstream bug as it seems. Upstream missed declaring and resolving function pointers for `wasm_runtime_set_wasi_addr_pool` and `wasm_runtime_set_wasi_ns_lookup_pool`. Instead, line 196 invokes those two functions directly. Because `<wasm_export.h>` provides their declarations, the compiler emits unresolved external symbol references.

Without `-liwasm`, the build fails with the following error at link time:
```
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: ./.libs/libcrun.a(libcrun_la-wamr.o): in function `libwamr_exec':
/build/source/src/libcrun/handlers/wamr.c:196:(.text+0x3db): undefined reference to `wasm_runtime_set_wasi_addr_pool'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: /build/source/src/libcrun/handlers/wamr.c:197:(.text+0x3ef): undefined reference to `wasm_runtime_set_wasi_ns_lookup_pool'
```
Adding `NIX_LDFLAGS` should be a temporary fix. We should remove it once upstream loads those two functions via dlsym.
