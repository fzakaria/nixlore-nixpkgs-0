From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Thu, 04 Sep 2025 16:16:22 +0000
Message-ID: <439255.rc2322711474@nixpkgs.nixlore.dev>
In-Reply-To: <439255.rc2322492739@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.rc2322492739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2322711474
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -31,23 +41,35 @@ let
> [...]
> +        callTest =
> +          config:
> +          if attrNamesOnly then
> +            hydraJob config.test
> +          else
> +            {
> +              ${system} = hydraJob config.driver;
> +            };

Ah right, should've checked what we're doing on the nixpkgs-side.

I'm not too happy about this still, but if there's precedence for this approach, then I'm OK with keeping this consistent and a refactor following up.

In this case the API breakage shouldn't be too bad anyways since the only way to discover these parameters is by reading the source-code anyways, so people would have to blatantly ignore the comment.
