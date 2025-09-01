From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: set meta.pkgConfigModules
Date: Mon, 01 Sep 2025 16:22:16 +0000
Message-ID: <436468.rc2314313739@nixpkgs.nixlore.dev>
In-Reply-To: <436468.rc2296679493@nixpkgs.nixlore.dev>
References: <436468@nixpkgs.nixlore.dev> <436468.rc2296679493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436468#discussion_r2314313739
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
> @@ -79,6 +81,7 @@ stdenv.mkDerivation rec {
>        ;
>      inherit (python3.pkgs) pillow imread;
>      haskell-webp = haskellPackages.webp;
> +    pkg-config = testers.hasPkgConfigModules { package = libwebp; };

> I would like to avoid refactoring the expression since adding `finalAttrs` introduces even more bikeshedding questions which I don't really have the patience for.

I fail to see the potential for bike-shedding here. There is a single `version` reference that needs to be adjusted to finalAttrs, which is really uncontroversial. Not adjusting the other tests would be totally fine, imho, as I said, this would be out of scope.

In any case my comment is not blocking, your PR is not technically wrong.
