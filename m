From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 17:46:14 +0000
Message-ID: <478194.rc2677075628@nixpkgs.nixlore.dev>
In-Reply-To: <478194.rc2676200665@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.rc2676200665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2677075628
X-GitHub-Login: MattSturgeon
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

Ah, I see. I have similar issues with `nexusmods-app.gameHashes`'s update script, which I resolved by adding a recursive passthru:

https://github.com/NixOS/nixpkgs/blob/90a97b48503f33326d4905c17ef447b183e376e6/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix#L14

In that update script I'm manually using `update-source-version` (from `common-update-scripts`), but `nix-update` probably works similarly.
