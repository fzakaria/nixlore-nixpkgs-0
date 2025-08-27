From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: avoid CI failures on non-github maintainer records
Date: Wed, 27 Aug 2025 07:31:10 +0000
Message-ID: <437407.rc2303123666@nixpkgs.nixlore.dev>
In-Reply-To: <437407.patch.43d5f641ee03@nixpkgs.nixlore.dev>
References: <437407@nixpkgs.nixlore.dev> <437407.patch.43d5f641ee03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437407#discussion_r2303123666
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

`pkgs.lib` is wrong, this could be a different nixpkgs instance. `lib` is passed as argument, while `pkgs` is taken from the local checkout.

This would need to be just `lib`, but maybe better:

```suggestion
    })
    # TODO: Simplify to `pkg.maintainers` once `githubId` is required.
    (builtins.filter (maintainer: maintainer ? githubId) pkg.maintainers)
```

(also note that for CI `githubId` is actually relevant)

Also, I would like to have a TODO in place, so that I don't forget to simplify this again when the time has come.
