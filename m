From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viber: 23.2.0.3 -> 24.9.0.3
Date: Thu, 09 Oct 2025 19:40:19 +0000
Message-ID: <438633.rc2417786778@nixpkgs.nixlore.dev>
In-Reply-To: <438633.patch.c54604e28644@nixpkgs.nixlore.dev>
References: <438633@nixpkgs.nixlore.dev> <438633.patch.c54604e28644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438633#discussion_r2417786778
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
> @@ -17,6 +18,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-2YJDADh/WCksAEIjngAdji98YGmwjpvxSBZkxAwFc7k=";
>    };
>  
> +  patches = [
> +    # CMake 4 dropped support of versions lower than 3.5

And support for 3.5 will be dropped soon as well.

Ref (again): #445447

> Versions older than <3.5 are unsupported by cmake 4. Versions between 3.5<=version<3.10 are deprecated and will lose support in a bit. The goal is to bump cmake compat version to at least 3.10+ so we won't have the same issues in half a year again.
If you are authoring patches, prefer bumping straight to 3.10.

Please try to write a patch to bump this to (at least) 3.10 and submit it to upstream, then vendor the patch if upstream doesn't immediately accept the patch.
