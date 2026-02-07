From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jj-pre-push: UX improvements
Date: Sat, 07 Feb 2026 00:22:05 +0000
Message-ID: <485151.rc2776513870@nixpkgs.nixlore.dev>
In-Reply-To: <485151.rc2776500515@nixpkgs.nixlore.dev>
References: <485151@nixpkgs.nixlore.dev> <485151.rc2776500515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485151#discussion_r2776513870
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
> @@ -1,10 +1,16 @@
> [...]
> -  fetchpatch2,
> +  installShellFiles,
> +
> +  withPrecommit ? true,
> +  pre-commit ? null,
>  }:
>  
> +assert !withPrecommit || pre-commit != null;

Arguably the whole assertion isn't needed (it could only trip if the user overrides pre-commit to be `null` without setting `withPrecommit` to false), but keeping it would also be reasonable.
