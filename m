From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: add web assembly engines
Date: Mon, 14 Sep 2026 06:28:25 +0000
Message-ID: <562695.rc4002693557@nixpkgs.nixlore.dev>
In-Reply-To: <562695.patch.b609e0d63998@nixpkgs.nixlore.dev>
References: <562695@nixpkgs.nixlore.dev> <562695.patch.b609e0d63998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562695#discussion_r4002693557
X-GitHub-Login: saschagrunert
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

The other three engines (wasmedge, wasmer, wasmtime) don't add a `-l` flag here because they're purely dlopen'd at runtime. Upstream's `wamr.c` also uses dlopen/dlsym exclusively (line 50: `dlopen("libiwasm.so", RTLD_NOW)`), and `configure.ac` only does `AC_CHECK_HEADERS([wasm_export.h])` for wamr, not `AC_CHECK_LIB`. Is `-liwasm` actually needed? If the build succeeds without it, this should be removed for consistency with the other engines.
