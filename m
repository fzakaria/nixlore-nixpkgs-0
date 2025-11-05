From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: unbreak
Date: Wed, 05 Nov 2025 00:24:52 +0000
Message-ID: <458647.rc2492399879@nixpkgs.nixlore.dev>
In-Reply-To: <458647.rc2492383487@nixpkgs.nixlore.dev>
References: <458647@nixpkgs.nixlore.dev> <458647.rc2492383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458647#discussion_r2492399879
X-GitHub-Login: mdaniels5757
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

That patch did not exist at the time I committed mine :)

It's quite plausible that daniel-fahey chooses to amend to address the comment about not using an eval-time fetcher. I therefore should not fetch the patch because "patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends."
