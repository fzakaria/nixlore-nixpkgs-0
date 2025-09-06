From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: add enableShared/enableStatic & shell completions
Date: Sat, 06 Sep 2025 11:37:43 +0000
Message-ID: <440501.rc2327052494@nixpkgs.nixlore.dev>
In-Reply-To: <440501.rc2326586741@nixpkgs.nixlore.dev>
References: <440501@nixpkgs.nixlore.dev> <440501.rc2326586741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440501#discussion_r2327052494
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
> @@ -67,6 +76,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +        --fish <("$out/bin/wasmtime" completion fish)
> +    ''
> +    + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +      installShellCompletion --cmd wasmtime \
> +        --bash "${buildPackages.wasmtime}"/share/bash-completion/completions/*.bash \
> +        --zsh "${buildPackages.wasmtime}"/share/zsh/site-functions/* \
> +        --fish "${buildPackages.wasmtime}"/share/fish/*/*
>      '';

Oh, I see, thank you. I didn't know this construct; out of interest I tried to use the second option and I run into infinite recursion, so I see now. The solution on this PR is working as expected:

```
❯ tree result
result
├── bin
│   └── wasmtime
└── share
    ├── bash-completion
    │   └── completions
    │       └── wasmtime.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── wasmtime.fish
    └── zsh
        └── site-functions
            └── _wasmtime
```
