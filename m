From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jj-pre-push: UX improvements
Date: Sat, 07 Feb 2026 13:17:32 +0000
Message-ID: <485151.rc2777536053@nixpkgs.nixlore.dev>
In-Reply-To: <485151.rc2776500515@nixpkgs.nixlore.dev>
References: <485151@nixpkgs.nixlore.dev> <485151.rc2776500515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485151#discussion_r2777536053
X-GitHub-Login: dtomvan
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

Didn't know about the `->` notation, thanks! I'll remove the assertion yeah, because you'd need to be explicitly messing with the overrides to make it break anyways.
