From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arity: init at 0.13.0
Date: Sun, 26 Jul 2026 20:50:49 +0000
Message-ID: <545402.rc3653405716@nixpkgs.nixlore.dev>
In-Reply-To: <545402.patch.b0a0caabcfe8@nixpkgs.nixlore.dev>
References: <545402@nixpkgs.nixlore.dev> <545402.patch.b0a0caabcfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545402#discussion_r3653405716
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arity/package.nix b/pkgs/by-name/ar/arity/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    installShellCompletion --cmd arity \
> +      --bash target/completions/arity.bash \
> +      --fish target/completions/arity.fish \
> +      --zsh target/completions/_arity
> +
> +    installManPage target/man/*
> +  '';
> +

To allow automated version bumping, please add

`passthru.updateScript = nix-update-script { };`

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates
