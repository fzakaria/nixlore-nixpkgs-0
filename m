From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: add enableShared/enableStatic & shell completions
Date: Sat, 06 Sep 2025 11:04:48 +0000
Message-ID: <440501.rc2326967008@nixpkgs.nixlore.dev>
In-Reply-To: <440501.rc2326586741@nixpkgs.nixlore.dev>
References: <440501@nixpkgs.nixlore.dev> <440501.rc2326586741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440501#discussion_r2326967008
X-GitHub-Login: nekowinston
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

So my understanding of this snippet (referenced from tree-sitter's nixpkgs shell completions) is that this is for `pkgsCross` cross compilation. First we need `wasmtime completion` to put the files under `$out/share/{bash,fish,zsh}` on our native architecture.
Then when building e.g. `pkgsCross.armv7l-hf-multiplatform.wasmtime`, `buildPackages` refers to the host architecture; the completions are copied from there to the cross-compilation target, since the build platform can't run `wasmtime completion` itself if it's targeting armv7.

I actually just tried this on my end with `nix-build . -A pkgsCross.armv7l-hf-multiplatform.wasmtime` and have noticed that our `cargoShortTarget` is wrong. I think it should be `stdenv.hostPlatform` instead of `stdenv.targetPlatform`, because the C API header `cp` fails.
