From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openproject-cli: init at 0.5.3
Date: Sun, 21 Sep 2025 18:52:27 +0000
Message-ID: <445022.rc2366348016@nixpkgs.nixlore.dev>
In-Reply-To: <445022.patch.815be1567e1c@nixpkgs.nixlore.dev>
References: <445022@nixpkgs.nixlore.dev> <445022.patch.815be1567e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445022#discussion_r2366348016
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openproject-cli/package.nix b/pkgs/by-name/op/openproject-cli/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    op completion zsh > completions/op.zsh
> +    op completion fish > completions/op.fish
> +
> +    # Install to correct standard locations
> +    installShellCompletion \
> +      --bash completions/op \
> +      --zsh completions/op.zsh \
> +      --fish completions/op.fish

Can just use process replacement to pipe into the command.

Also a silly nit but it's usually in alphabetical order.
```suggestion
    installShellCompletion --cmd op \
      --bash <($out/bin/op completion bash) \
      --fish <($out/bin/op completion fish) \
      --fish <($out/bin/op completion zsh)
```
