From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: 12.1 -> 13
Date: Fri, 31 Oct 2025 13:24:18 +0000
Message-ID: <457234.rc2481408537@nixpkgs.nixlore.dev>
In-Reply-To: <457234.patch.81b673c8d1d3@nixpkgs.nixlore.dev>
References: <457234@nixpkgs.nixlore.dev> <457234.patch.81b673c8d1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457234#discussion_r2481408537
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
> @@ -55,16 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  '';
> -
> -  # Dirty approach to add patches after cargoSetupPostUnpackHook
> -  # We should eventually use a cargo vendor patch hook instead
> -  preConfigure = ''
> -    pushd ../$(stripHash $cargoDeps)/glycin-2.*
> -      patch -p3 < ${libglycin.passthru.glycinPathsPatch}
> -    popd

This shouldn't be necessary anymore as the store path is upstream: https://gitlab.gnome.org/GNOME/glycin/-/blob/2.0.4/glycin/src/sandbox.rs?ref_type=tags#L293-296
