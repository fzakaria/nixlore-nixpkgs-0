From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Thu, 04 Sep 2025 15:25:07 +0000
Message-ID: <439255.rc2322549108@nixpkgs.nixlore.dev>
In-Reply-To: <439255.rc2322492739@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.rc2322492739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2322549108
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

> it seems a little awkward to add `attrNamesOnly` to a (de-facto) public entry-point that only has an effect on a single attribute (nixosTests).

I do agree here, but the way to fix that would be to make this have an effect on all the attributes - not add more special casing elsewhere.

`pkgs/top-level/release.nix` has the same thing. The `attrNamesOnly` code only affects *some* attributes. In that case it's the big majority (all packages), but there are some that are not affected.

I don't particularly like the `attrNamesOnly` parameter in either of the two files, but that's a problem to solve on a different day. For now, the `ci/eval/..` files are rather clean. And I would like to avoid special casing in these files as much as possible, because the code in `ci/` code should ideally be able to evaluate *any* nixpkgs revision, without knowing too many implementation details.

Hope that makes sense.
