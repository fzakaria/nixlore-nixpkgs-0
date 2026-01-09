From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 17:05:42 +0000
Message-ID: <478194.rc2676946879@nixpkgs.nixlore.dev>
In-Reply-To: <478194.rc2676200665@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.rc2676200665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2676946879
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
> @@ -54,6 +54,35 @@ stdenv.mkDerivation rec {
> [...]
> +        rm $out/smartmontools/drivedb.h.raw.asc
> +      '';
> +    };
> +
> +    installPhase = ''
> +      cp $src/smartmontools/drivedb.h $out
> +    '';
> +  };

I'd also like it to not be two derivations, as it seems kinda silly, but I structured it this way so that nix-update would be able to find the `src` attribute, because as best I can tell it's otherwise unable to automatically update.
