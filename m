From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm-fixup-state-db: make it depend on nodejs-slim
Date: Fri, 12 Jun 2026 12:20:14 +0000
Message-ID: <528786.rc3403280209@nixpkgs.nixlore.dev>
In-Reply-To: <528786.rc3391842077@nixpkgs.nixlore.dev>
References: <528786@nixpkgs.nixlore.dev> <528786.rc3391842077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528786#discussion_r3403280209
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/symlink.nix b/pkgs/development/web/nodejs/symlink.nix
> @@ -44,6 +44,10 @@
>                  "man"
>                  "out"
>                  "static"
> +
> +                # Filter out outputs that didn't exist on 25.11
> +                "npm"
> +                "corepack"

Thanks for the explanation, I think it cleared up for me, though I didn't check the git history of nodejs. My understanding: these attributes only existed for only a short time on stable (less than a month) by accident, and people didn't have the incentive to use it. Then a warning was added to deter people from using it. So most likely there are 0 out of tree dependencies on it and it's safe to backport.
I don't have a better solution for it either.
