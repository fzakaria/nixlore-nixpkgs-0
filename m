From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciinema_3: Install manpages and shell completions
Date: Wed, 27 Aug 2025 12:14:27 +0000
Message-ID: <437474.rc2303747046@nixpkgs.nixlore.dev>
In-Reply-To: <437474.patch.7fa7a615f5f9@nixpkgs.nixlore.dev>
References: <437474@nixpkgs.nixlore.dev> <437474.patch.7fa7a615f5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437474#discussion_r2303747046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciinema_3/package.nix b/pkgs/by-name/as/asciinema_3/package.nix
> @@ -21,7 +22,18 @@ let
> [...]
> +    nativeBuildInputs = [ installShellFiles ];
> +
> +    postInstall = ''
> +      installManPage gendir/man/*
> +      installShellCompletion --cmd asciinema \
> +            --bash gendir/completion/asciinema.bash \
> +            --fish gendir/completion/asciinema.fish \
> +            --zsh gendir/completion/_asciinema

```suggestion
      installShellCompletion --cmd asciinema \
        --bash gendir/completion/asciinema.bash \
        --fish gendir/completion/asciinema.fish \
        --zsh gendir/completion/_asciinema
```
