From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Thu, 04 Sep 2025 15:50:40 +0000
Message-ID: <439255.rc2322638398@nixpkgs.nixlore.dev>
In-Reply-To: <439255.rc2322492739@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.rc2322492739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2322638398
X-GitHub-Login: wolfgangwalther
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

Maybe it's not clear from the diff, but the name of `attrNamesOnly` and also the big comment at the top have all been copied 1:1 from `pkgs/top-level/release.nix`. So these are not "newly introduced" just for this change.
