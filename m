From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Thu, 04 Sep 2025 15:04:12 +0000
Message-ID: <439255.rc2322492739@nixpkgs.nixlore.dev>
In-Reply-To: <439255.patch.e3f583c5bf44@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.patch.e3f583c5bf44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2322492739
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

Is it strictly necessary to go this approach instead of e.g. hardcoding a single system in the evaluation and checking the diff then?

Even though it's supposed to be internal, it seems a little awkward to add `attrNamesOnly` to a (de-facto) public entry-point that only has an effect on a single attribute (nixosTests).
