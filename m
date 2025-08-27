From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: avoid CI failures on non-github maintainer records
Date: Wed, 27 Aug 2025 14:59:45 +0000
Message-ID: <437407.rc2304240991@nixpkgs.nixlore.dev>
In-Reply-To: <437407.rc2303123666@nixpkgs.nixlore.dev>
References: <437407@nixpkgs.nixlore.dev> <437407.rc2303123666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437407#discussion_r2304240991
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -102,7 +102,7 @@ let
>        inherit (maintainer) github;
>        packageName = pkg.name;
>        dueToFiles = pkg.filenames;
> -    }) pkg.maintainers
> +    }) (builtins.filter (maintainer: pkgs.lib.hasAttrByPath [ "github" ] maintainer) pkg.maintainers)

Nope, CI won't do anything with `github`, it will *only* use `githubId`.
