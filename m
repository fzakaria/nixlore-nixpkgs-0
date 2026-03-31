From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 31 Mar 2026 17:29:45 +0000
Message-ID: <497465.rc3017299763@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3012743276@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3012743276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3017299763
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,238 @@
> [...]
> +        --no-progress \
> +        --frozen-lockfile
> +
> +      for filter in apps/{desktop,server,web} packages/{contracts,shared}; do
> +        set -- "$@" --filter "$filter"
> +      done
> +
> +      bun install "$@"

I switched this to an explicit `bunInstallArgs` array, so we are no longer reusing `$@` and still preserve the repeated `--filter` flags.
