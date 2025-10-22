From: "BronzeDeer" <BronzeDeer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-completion-sync: init at 0.3.3
Date: Wed, 22 Oct 2025 09:30:04 +0000
Message-ID: <451695.rc2451184545@nixpkgs.nixlore.dev>
In-Reply-To: <451695.patch.60da627bb15b@nixpkgs.nixlore.dev>
References: <451695@nixpkgs.nixlore.dev> <451695.patch.60da627bb15b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451695#discussion_r2451184545
X-GitHub-Login: BronzeDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-completion-sync/package.nix b/pkgs/by-name/zs/zsh-completion-sync/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    plugindir="$out/share/zsh/site-functions"

Since the plugin is meant to be sourced explicitly (it has or atleast had some sensitivity to load order) rather than be autoloaded as a competion function etc, it should likely go into `$out/share/zsh-completion-sync/` by convention (compare how [zsh-autocomplete](https://github.com/NixOS/nixpkgs/blob/5e2a59a5b1a82f89f2c7e598302a9cacebb72a67/pkgs/by-name/zs/zsh-autocomplete/package.nix#L20) or [zsh-nix-shell](https://github.com/NixOS/nixpkgs/blob/5e2a59a5b1a82f89f2c7e598302a9cacebb72a67/pkgs/by-name/zs/zsh-nix-shell/package.nix#L25) do it)
