From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: add web assembly engines
Date: Mon, 14 Sep 2026 10:14:25 +0000
Message-ID: <562695.rc4004166737@nixpkgs.nixlore.dev>
In-Reply-To: <562695.patch.b609e0d63998@nixpkgs.nixlore.dev>
References: <562695@nixpkgs.nixlore.dev> <562695.patch.b609e0d63998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562695#discussion_r4004166737
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
> @@ -80,17 +92,44 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optionals withLibkrunSEV [
>      libkrun-sev
> +  ]
> +  ++ lib.optionals withWasmtime [
> +    wasmtime

`wasmtime` resolves to the `out` output (the CLI binary). The build only needs `wasmtime.dev` (for the `AC_CHECK_HEADERS([wasmtime.h])` configure check) and `wasmtime.lib` (for the postPatch store path). Drop this line to avoid pulling the CLI into the build closure.
