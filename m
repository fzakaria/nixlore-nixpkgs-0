From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: add enableShared/enableStatic & shell completions
Date: Sat, 06 Sep 2025 06:53:17 +0000
Message-ID: <440501.rc2326586741@nixpkgs.nixlore.dev>
In-Reply-To: <440501.patch.dfd0030eaba4@nixpkgs.nixlore.dev>
References: <440501@nixpkgs.nixlore.dev> <440501.patch.dfd0030eaba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440501#discussion_r2326586741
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

Do you know if there's a difference between those two in practice? (Does `wasmtime completion` do anything other than cat the completion files?).

I'm asking because if not, we could simplify to just run the second option in both cases, when `stdenv.buildPlatform.canExecute` and when it cannot.
