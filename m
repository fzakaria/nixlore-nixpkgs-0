From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 31 Mar 2026 15:35:58 +0000
Message-ID: <497465.rc3016712780@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3012743276@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3012743276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3016712780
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

I missed one `+` but generally I do not think we should overwrite the derivations $@ and I have not seen that before.
