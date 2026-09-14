From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: add web assembly engines
Date: Mon, 14 Sep 2026 10:14:26 +0000
Message-ID: <562695.rc4004166741@nixpkgs.nixlore.dev>
In-Reply-To: <562695.patch.b609e0d63998@nixpkgs.nixlore.dev>
References: <562695@nixpkgs.nixlore.dev> <562695.patch.b609e0d63998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562695#discussion_r4004166741
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
> @@ -80,17 +92,44 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ];
>  
>    enableParallelBuilding = true;
>    strictDeps = true;
>  
>    env = {
> -    NIX_LDFLAGS = "-lcriu";
> +    NIX_LDFLAGS = "-lcriu" + lib.optionalString withWamr " -liwasm";

This workaround is legitimate (upstream calls `wasm_runtime_set_wasi_addr_pool` and `wasm_runtime_set_wasi_ns_lookup_pool` directly at lines 196-197 of `wamr.c` instead of loading them via dlsym like the other 17 functions). Worth a short comment so a future maintainer knows when it can be removed, e.g.:
```nix
# wamr.c calls two functions directly instead of via dlsym (upstream bug)
NIX_LDFLAGS = "-lcriu" + lib.optionalString withWamr " -liwasm";
```
