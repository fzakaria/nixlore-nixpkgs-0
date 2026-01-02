From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] units: remove prePatch
Date: Fri, 02 Jan 2026 15:53:24 +0000
Message-ID: <476259.rc2657948600@nixpkgs.nixlore.dev>
In-Reply-To: <476259.rc2657933907@nixpkgs.nixlore.dev>
References: <476259@nixpkgs.nixlore.dev> <476259.rc2657933907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476259#discussion_r2657948600
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/units/package.nix b/pkgs/by-name/un/units/package.nix
> @@ -30,16 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ++ lib.optionals enableCurrenciesUpdater [
> -    pythonEnv
> -  ];
> +  buildInputs = [ readline ];
>  
> -  prePatch = lib.optionalString enableCurrenciesUpdater ''
> +  postPatch = lib.optionalString enableCurrenciesUpdater ''
>      substituteInPlace units_cur \

Adding `pythonEnv` to `buildInputs` should be enough to resolve your issue
