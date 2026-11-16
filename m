From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Mon, 16 Nov 2026 03:19:20 +0000
Message-ID: <561437.rc4581663420@nixpkgs.nixlore.dev>
In-Reply-To: <561437.patch.ac3c547cfd58@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev> <561437.patch.ac3c547cfd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#discussion_r4581663420
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
> @@ -5,34 +5,70 @@
> [...]
> +    make man/actionlint.1 PANDOC='pandoc --standalone --from=markdown-smart ${
> +      if lib.versionOlder pandoc.version "3.8" then "--no-highlight" else "--syntax-highlighting=none"
> +    }'
>      installManPage man/actionlint.1
> +    installShellCompletion --cmd actionlint \
> +      --bash <("$out/bin/actionlint" -completion bash) \
> +      --zsh <("$out/bin/actionlint" -completion zsh) \
> +      --fish <("$out/bin/actionlint" -completion fish)

`installShellCompletion` should be conditional on `stdenv.buildPlatform.canExecute stdenv.hostPlatform`. For an example, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/es/espflash/package.nix#L40.
