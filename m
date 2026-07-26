From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatou: init at 0.6.0
Date: Sun, 26 Jul 2026 22:36:39 +0000
Message-ID: <545404.rc3653591730@nixpkgs.nixlore.dev>
In-Reply-To: <545404.rc3653257079@nixpkgs.nixlore.dev>
References: <545404@nixpkgs.nixlore.dev> <545404.rc3653257079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545404#discussion_r3653591730
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    installShellCompletion --cmd fatou \
> +      --bash target/completions/fatou.bash \
> +      --fish target/completions/fatou.fish \
> +      --zsh target/completions/_fatou
> +
> +    installManPage target/man/*
> +  '';
> +

Without the update script, the default nixpkgs-update will bump the `src` FOD. However, Rust projects also have a Cargo dependencies FOD secured with `cargoHash`. If the lockfile changes on a naive version bump, the build will fail. By using this update script explicitly, nix-update is smarter and will know the package is a Rust project and has heuristics for updating the cargo deps FOD.
