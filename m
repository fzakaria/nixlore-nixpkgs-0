From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Mon, 01 Sep 2025 03:57:42 +0000
Message-ID: <438728.rc2312836675@nixpkgs.nixlore.dev>
In-Reply-To: <438728.rc2312191197@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.rc2312191197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312836675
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

> I'll submit a patch upstream to see if we can get a "default" cable dir via envars.

I'm still not sure that's a good idea, as that would continue to prevent user-specific channels from being used OOTB without modifying the wrapper in some way (in this case, removing the env var or setting `--cable-dir` explicitly)

Ideally it'd be something a bit more advanced, like falling back on "global" channels installed with the package when none are present in `~/.config`. This would also probably benefit other distros and users of them
