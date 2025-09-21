From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openproject-cli: init at 0.5.3
Date: Sun, 21 Sep 2025 18:54:07 +0000
Message-ID: <445022.rc2366348562@nixpkgs.nixlore.dev>
In-Reply-To: <445022.patch.815be1567e1c@nixpkgs.nixlore.dev>
References: <445022@nixpkgs.nixlore.dev> <445022.patch.815be1567e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445022#discussion_r2366348562
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openproject-cli/package.nix b/pkgs/by-name/op/openproject-cli/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    mkdir -p completions
> +    PATH="$out/bin:$PATH"
> +
> +    op completion bash > completions/op
> +    op completion zsh > completions/op.zsh
> +    op completion fish > completions/op.fish
> +
> +    # Install to correct standard locations

Without this guard it will attempt to run the built executable. This may not work if cross-compiling. 
```suggestion
    ''
    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
