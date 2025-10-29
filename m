From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Wed, 29 Oct 2025 13:12:50 +0000
Message-ID: <456481.rc2472971118@nixpkgs.nixlore.dev>
In-Reply-To: <456481.rc2472846852@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.rc2472846852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2472971118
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

Also note that the draft for https://github.com/NixOS/nixpkgs/pull/451168 currently uses `maintainers.json` to allow maintainers to merge stuff. So this is very relevant.

(although this is a part that I would like to change in general, both for that draft as well as for the reviewer requests)
