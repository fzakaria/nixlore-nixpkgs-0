From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Wed, 29 Oct 2025 13:02:39 +0000
Message-ID: <456481.rc2472937158@nixpkgs.nixlore.dev>
In-Reply-To: <456481.rc2472846852@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.rc2472846852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2472937158
X-GitHub-Login: infinisil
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

Nah, `maintainers.json` is unchanged, see https://github.com/NixOS/nixpkgs/pull/456481/files#diff-407c14e59970aca7943ca7b0c2b3ed8fbab1e8b194223378cf613926e31b222eL182-R182
