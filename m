From: "nemeott" <nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Tue, 03 Mar 2026 17:57:40 +0000
Message-ID: <478650.c3992678830@nixpkgs.nixlore.dev>
In-Reply-To: <478650@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#issuecomment-3992678830
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nemeott I forgot to review updateScript. It isn't working as expected
> 
> ```
> ./pkgs/by-name/mu/musescore-evolution/update.sh: line 12: UPDATE_NIX_ATTR_PATH: unbound variable
> ```
> 
> ```
> git diff|cat
> diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
> index 2e8ca20d2d02..7e4a357e0def 100644
> --- a/pkgs/by-name/mu/musescore-evolution/package.nix
> +++ b/pkgs/by-name/mu/musescore-evolution/package.nix
> @@ -26,13 +26,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "musescore-evolution";
> -  version = "3.7.0-unstable-2026-01-12";
> +  version = "0-unstable-2026-02-28";
>  
>    src = fetchFromGitHub {
>      owner = "Jojo-Schmitz";
>      repo = "MuseScore";
> -    rev = "0b4543baca9b1b70d54cecb33cbf846dabc073d1";
> -    hash = "sha256-piOXHKlnfCO1n0kAgeszqa6JVoHgF8B2OF7agpadGKQ=";
> +    rev = "34d8792feceabee9981a7ad60725ad75bc088fe0";
> +    hash = "sha256-enmuF92y8VE4VFPJAkE58Sew+z28gxTEQnLgk51a/iY=";
>    };
>  
>    patches = [
> ```

Right, that's because it assumes the update script is being run by the `nix-update` command. I'll fix it so it works standalone too.
