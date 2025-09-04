From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Thu, 04 Sep 2025 19:21:04 +0000
Message-ID: <439255.rc2323248918@nixpkgs.nixlore.dev>
In-Reply-To: <439255.patch.63e6fc4c4324@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev> <439255.patch.63e6fc4c4324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#discussion_r2323248918
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -103,9 +103,14 @@ let
> [...]
> -          # Set the "11.by: package-maintainer" label to whether all packages directly
> -          # changed are maintained by the PR's author.
>            // {
> +            "10.rebuild-nixos-tests" =
> +              lib.elem "nixosTests.simple" (extractPackageNames diffAttrs.rebuilds) &&
> +              # Only set this label when no other label with indication for staging has been set.
> +              # This avoids confusion whether to target staging or batch this with kernel updates.
> +              lib.last (lib.sort lib.lessThan (lib.attrValues rebuildCountByKernel)) <= 500;

I added this in the last push, which addresses https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3254874018.

@emilazy like this?
