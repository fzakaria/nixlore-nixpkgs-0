From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: 0.15.3 -> 0.20.0
Date: Tue, 02 Dec 2025 12:35:04 +0000
Message-ID: <466260.rc2580983610@nixpkgs.nixlore.dev>
In-Reply-To: <466260.patch.8c572fcacf98@nixpkgs.nixlore.dev>
References: <466260@nixpkgs.nixlore.dev> <466260.patch.8c572fcacf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466260#discussion_r2580983610
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upterm/package.nix b/pkgs/by-name/up/upterm/package.nix
> @@ -30,8 +30,14 @@ buildGoModule rec {
> [...]
> +    # Workaround: upterm wants to write an empty log file to $HOME/.local/state/upterm/upterm.log which is not allowed
> +    export HOME=/tmp
> +    for cmd in upterm uptermd; do
> +      installShellCompletion --cmd $cmd \
> +        --bash <($out/bin/$cmd completion bash) \
> +        --fish <($out/bin/$cmd completion fish) \
> +        --zsh <($out/bin/$cmd completion zsh)
> +    done

`lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)`
