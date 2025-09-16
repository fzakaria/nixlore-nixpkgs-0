From: "BronzeDeer" <BronzeDeer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobra-cli: fix generated zsh completion function
Date: Tue, 16 Sep 2025 08:58:54 +0000
Message-ID: <441206.rc2351570299@nixpkgs.nixlore.dev>
In-Reply-To: <441206.rc2341909432@nixpkgs.nixlore.dev>
References: <441206@nixpkgs.nixlore.dev> <441206.rc2341909432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441206#discussion_r2351570299
X-GitHub-Login: BronzeDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cobra-cli/package.nix b/pkgs/by-name/co/cobra-cli/package.nix
> @@ -44,6 +44,12 @@ buildGoModule rec {
> [...]
>        --fish <($out/bin/cobra-cli completion fish) \
>        --zsh <($out/bin/cobra-cli completion zsh) \
> +
> +    # Ironically, cobra-cli still uses old, slightly buggy completion code
> +    # This will correct the #compdef tag and add separate compdef line
> +    # allowing direct sourcing to also activate the completion
> +    substituteInPlace "$out/share/zsh/site-functions/_cobra-cli" \
> +      --replace-warn '#compdef _cobra-cli cobra-cli' "#compdef cobra-cli''\ncompdef _cobra-cli cobra-cli"

I amended the commit and also rebased on current master
