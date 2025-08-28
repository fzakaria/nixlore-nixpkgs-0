From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: avoid CI failures on non-github maintainer records
Date: Thu, 28 Aug 2025 00:18:47 +0000
Message-ID: <437407.rc2305694855@nixpkgs.nixlore.dev>
In-Reply-To: <437407.rc2303123666@nixpkgs.nixlore.dev>
References: <437407@nixpkgs.nixlore.dev> <437407.rc2303123666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437407#discussion_r2305694855
X-GitHub-Login: zeuner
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

Thanks. The code suggestions look reasonable, although it's harder to test for me since it's outside of `ofborg` now.
