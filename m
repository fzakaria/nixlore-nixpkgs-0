From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 21:04:48 +0000
Message-ID: <438728.rc2312627448@nixpkgs.nixlore.dev>
In-Reply-To: <438728.rc2312191197@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.rc2312191197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312627448
X-GitHub-Login: RossSmyth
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

I'll submit a patch upstream to see if we can get a "default" cable dir via envars. The main motivation I had for vendoring it wasn't reproducibility, but ensuring that television "just works" when a user runs something like `, tv files`, and not having to download the cables first.
