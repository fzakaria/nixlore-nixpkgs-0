From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Mon, 30 Mar 2026 23:55:51 +0000
Message-ID: <497465.rc3012743276@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3012743276
X-GitHub-Login: SuperSandro2000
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

```suggestion
      local -a filterArgs
      for filter in apps/{desktop,server,web} packages/{contracts,shared}; do
        filterArgs+=(--filter "$filter")
      done

      bun install --ignore-scripts --no-progress --frozen-lockfile "${localArgs[@]}"
```
