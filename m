From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Wed, 29 Oct 2025 13:10:52 +0000
Message-ID: <456481.rc2472963801@nixpkgs.nixlore.dev>
In-Reply-To: <456481.rc2472846852@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.rc2472846852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2472963801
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

Ah, right, sorry for missing that. So with the interface staying the same, the maintainers file will still not have the same contents, because it's now returning `nonTeamMaintainers`, correct?

That means it will still fail to apply the `11.by: package-maintainer` and `12.approved-by: package-maintainer` labels when the maintainer is part of a team. So yes, this breaks the labeler.
