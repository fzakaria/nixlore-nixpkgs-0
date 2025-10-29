From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Wed, 29 Oct 2025 12:35:37 +0000
Message-ID: <456481.rc2472846852@nixpkgs.nixlore.dev>
In-Reply-To: <456481.patch.193deb853344@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.patch.193deb853344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2472846852
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -94,20 +95,43 @@ let
> [...]
> +    (lib.mapAttrs (_team: lib.map (pkg: pkg.packageName)))
> +  ];
>  in
> -packagesPerMaintainer
> +{
> +  users = byUser;
> +  teams = byTeam;
> +}

Changing the return value here breaks the other consumer of `maintainers.json`, which is `ci/github-script/labels.js`.
