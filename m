From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: 8.4.1.25072401 -> 8.5.2.26010301-unstable-2026-03-27; add ulysseszhan as maintainer
Date: Sun, 05 Apr 2026 16:17:56 +0000
Message-ID: <504002.rc3037051442@nixpkgs.nixlore.dev>
In-Reply-To: <504002.rc3036714898@nixpkgs.nixlore.dev>
References: <504002@nixpkgs.nixlore.dev> <504002.rc3036714898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504002#discussion_r3037051442
X-GitHub-Login: UlyssesZh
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

It is to reduce large string interpolation. It can be put in buildPhade.
