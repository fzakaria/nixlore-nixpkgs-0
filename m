From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] quartus-prime-lite.unwrapped: rewrite using exposed passthru attributes
Date: Fri, 23 Oct 2026 08:59:37 +0000
Message-ID: <546323.rc4357847064@nixpkgs.nixlore.dev>
In-Reply-To: <546323.patch.48fa46c3b7a4@nixpkgs.nixlore.dev>
References: <546323@nixpkgs.nixlore.dev> <546323.patch.48fa46c3b7a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546323#discussion_r4357847064
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
> @@ -75,7 +90,14 @@ buildFHSEnv rec {
> [...]
> +      # `pkgsi686Linux`, a spliced package set (see the "splicing code does not
> +      # handle `pkgsi686Linux` well" comment in buildFHSEnv.nix), and `.extend`
> +      # rebuilds the whole fixed point instead of overriding a single
> +      # derivation. That drops the splice, so every package pulled from this
> +      # set below (not just the ones touching `libpng`) ends up rebuilt from an
> +      # independent, non-spliced i686 bootstrap instead of sharing store paths
> +      # with the rest of the closure.
>        freetype = pkgs.freetype.override { libpng = libpng12; };

Hey, why do we need this at all? `libpng12` has [various security issues](https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:libpng:libpng:1.2.59:-:*:*:*:*:*:*&resultType=records), it should not be pinned. This pin is from 7 years ago, has it ever been reexamined since?
