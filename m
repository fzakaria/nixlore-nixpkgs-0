From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: 8.4.1.25072401 -> 8.5.2.26010301-unstable-2026-03-27; add ulysseszhan as maintainer
Date: Sun, 05 Apr 2026 10:52:31 +0000
Message-ID: <504002.rc3036714898@nixpkgs.nixlore.dev>
In-Reply-To: <504002.patch.36837cc62c93@nixpkgs.nixlore.dev>
References: <504002@nixpkgs.nixlore.dev> <504002.patch.36837cc62c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504002#discussion_r3036714898
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -50,86 +113,157 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    + lib.optionalString withDoc ''
> +      pushd sphinx
> +      mkdir -p source/inc
> +      python ../renpy.py .
> +      RENPY_NO_FIGURES=1 sphinx-build -E -a source ../doc
> +      popd
> +    '';
> +

What's the reason for separating that into `postBuild`? Can't we do it in the build phase?
