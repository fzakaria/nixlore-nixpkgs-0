From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: avoid CI failures on non-github maintainer records
Date: Wed, 27 Aug 2025 14:55:46 +0000
Message-ID: <437407.rc2304225252@nixpkgs.nixlore.dev>
In-Reply-To: <437407.rc2303123666@nixpkgs.nixlore.dev>
References: <437407@nixpkgs.nixlore.dev> <437407.rc2303123666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437407#discussion_r2304225252
X-GitHub-Login: MattSturgeon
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

Should we actually be filtering for maintainers that have _either_ `github` or `githubId`?

Surely if the maintainer entry has one but not the other, CI should process that maintainer and spit out the appropriate error?

```suggestion
    }) (builtins.filter (maintainer: maintainer ? github || maintainer ? githubId) pkg.maintainers)
```
