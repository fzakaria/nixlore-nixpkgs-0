From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: add web assembly engines
Date: Mon, 14 Sep 2026 06:28:25 +0000
Message-ID: <562695.rc4002693553@nixpkgs.nixlore.dev>
In-Reply-To: <562695.patch.b609e0d63998@nixpkgs.nixlore.dev>
References: <562695@nixpkgs.nixlore.dev> <562695.patch.b609e0d63998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562695#discussion_r4002693553
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
> @@ -15,8 +15,16 @@
> [...]
> +  wasmer,
> +  wasmtime,
>    withLibkrun ? lib.meta.availableOn stdenv.hostPlatform libkrun,
>    withLibkrunSEV ? false,
> +  withWamr ? false,
> +  withWasmedge ? true,
> +  withWasmer ? false,
> +  withWasmtime ? true,

Same as wasmedge: upstream marks this `(EXPERIMENTAL)`, and defaulting `true` pulls in three outputs (`wasmtime`, `wasmtime.dev`, `wasmtime.lib` at lines 93-95) for every default crun build. Should default to `false` or at minimum use `lib.meta.availableOn` like libkrun.
