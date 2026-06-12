From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm-fixup-state-db: make it depend on nodejs-slim
Date: Fri, 12 Jun 2026 12:38:28 +0000
Message-ID: <528786.rc3403377987@nixpkgs.nixlore.dev>
In-Reply-To: <528786.rc3391842077@nixpkgs.nixlore.dev>
References: <528786@nixpkgs.nixlore.dev> <528786.rc3391842077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528786#discussion_r3403377987
X-GitHub-Login: aduh95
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

To clarify, `nodejs.npm` and `nodejs.corepack` were added alongside the warning, there was not a time on stable nor unstable when those existed without warnings. (`nodejs-slim.npm` and `nodejs-slim.corepack` are the ones without warnings)

On 25.11 and earlier, there was neither `nodejs.npm` nor `nodejs-slim.npm`.
`nodejs.npm` and `nodejs.corepack` (with warnings) have been on stable only since 26.05 is stable, so I think less than a month, indeed by accident.
