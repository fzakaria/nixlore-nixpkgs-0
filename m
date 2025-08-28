From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: avoid CI failures on non-github maintainer records
Date: Thu, 28 Aug 2025 06:35:48 +0000
Message-ID: <437407.rc2306362343@nixpkgs.nixlore.dev>
In-Reply-To: <437407.patch.43d5f641ee03@nixpkgs.nixlore.dev>
References: <437407@nixpkgs.nixlore.dev> <437407.patch.43d5f641ee03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437407#discussion_r2306362343
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -95,14 +95,20 @@ let
> [...]
> +      (maintainer: {
> +        id = maintainer.githubId;
> +        inherit (maintainer) github;
> +        packageName = pkg.name;
> +        dueToFiles = pkg.filenames;
> +      })
> +      # TODO: If community consensus (e.g. an RFC) makes `githubId` mandatory,
> +      #  simplify to `pkg.maintainers`

Community consensus is already reached, this is just about getting the implementation merged, so I won't accept this TODO either.
