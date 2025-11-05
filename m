From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: unbreak
Date: Wed, 05 Nov 2025 00:26:45 +0000
Message-ID: <458647.rc2492402251@nixpkgs.nixlore.dev>
In-Reply-To: <458647.rc2492383487@nixpkgs.nixlore.dev>
References: <458647@nixpkgs.nixlore.dev> <458647.rc2492383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458647#discussion_r2492402251
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -30,7 +30,14 @@ let
> [...]
>        };
> -      treefmtEval = (import treefmtNixSrc).evalModule pkgs {
> +      # Will be upstreamed shortly
> +      # error: hash mismatch in file downloaded from 'https://biomejs.dev/schemas/2.1.2/schema.json':
> +      patchedTreefmtNixSrc = pkgs.applyPatches {
> +        src = treefmtNixSrc;
> +        name = "unbreak-ci-20251104";
> +        patches = [ ./treefmt-nix-biome-fix.patch ];

> patches referencing open pull requests will change when the PR is updated

Yep, that's why I linked the _commit_ patch not the _PR_ patch 😉 

> GitHub usually garbage collect commits that are no longer reachable due to rebases/amends

I haven't observed that in practice, but that's fair.

(Regardless, this is only for future reference. This PR will be closed by #458658)
