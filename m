From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: avoid massive chain of optionalAttrs
Date: Mon, 27 Jul 2026 19:20:41 +0000
Message-ID: <542082.rc3660249691@nixpkgs.nixlore.dev>
In-Reply-To: <542082.patch.62de022b90b0@nixpkgs.nixlore.dev>
References: <542082@nixpkgs.nixlore.dev> <542082.patch.62de022b90b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542082#discussion_r3660249691
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -1094,42 +1094,45 @@ lib.fix (
> [...]
> +        ${if args ? teams then "teams" else null} = args.teams;
> +        ${if args ? hydraPlatforms then "hydraPlatforms" else null} = args.hydraPlatforms;
> +        ${if args ? badPlatforms then "badPlatforms" else null} = args.badPlatforms;
> +        ${if args ? changelog then "changelog" else null} = args.changelog;
> +        ${if args ? mainProgram then "mainProgram" else null} = args.mainProgram;
> +      };
> +    }
> +    // {

This could be deleted, no?
