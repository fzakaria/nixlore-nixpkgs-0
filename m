From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 02:30:18 +0000
Message-ID: <438728.rc2312191197@nixpkgs.nixlore.dev>
In-Reply-To: <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312191197
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -1,60 +1,96 @@
> [...]
> +
> +      installShellCompletion --cmd tv \
> +        television/utils/shell/completion.bash \
> +        television/utils/shell/completion.fish \
> +        television/utils/shell/completion.zsh
> +
> +      mkdir -p "$share/share"
> +      cp -r cable/unix "$share/share"

But I'm not really sure why we're copying these and overriding the cable directory at all. I can only really assume this is a reproducibility benefit? But I don't think that'd be worthwile

As far as I'm aware, out of band updates to channels are very much the intention upstream. I don't know what real-world benefit we'd get from vendoring channels this way when compatibility mechanisms are in place internally, and I'm not aware of a single breakage resulting from this. I'm also fairly sure this would outright break setting `--cable-dir` manually, as well as prevent any custom channels from being loaded at all really
