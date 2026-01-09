From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 18:16:53 +0000
Message-ID: <478194.rc2677159240@nixpkgs.nixlore.dev>
In-Reply-To: <478194.rc2676200665@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.rc2676200665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2677159240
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

Okay it ended up a little ugly because `downloadToTemp` doesn't apply to `fetchFromGitHub` in the same way, but it works.
