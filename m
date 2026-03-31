From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 31 Mar 2026 02:03:36 +0000
Message-ID: <497465.rc3013046764@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3012743276@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3012743276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3013046764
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

I am keeping the current `set --` loop here. We need to accumulate repeated `--filter` flags for each path, and the suggested array version would overwrite the previous entries and then expand `localArgs`, which is not defined.
