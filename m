From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nexusmods-app: 0.14.3 -> 0.15.2
Date: Wed, 20 Aug 2025 14:12:44 +0000
Message-ID: <433654.rc2288322570@nixpkgs.nixlore.dev>
In-Reply-To: <433654.rc2282407025@nixpkgs.nixlore.dev>
References: <433654@nixpkgs.nixlore.dev> <433654.rc2282407025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433654#discussion_r2288322570
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -23,15 +23,17 @@ let
> [...]
>      url = "https://github.com/Nexus-Mods/NexusMods.App.git";
>      rev = "refs/tags/v${finalAttrs.version}";
> -    hash = "sha256-B2gIRVeaTwYEnESMovwEJgdmLwRNA7/nJs7opNhiyyA=";
> +    hash = "sha256-WI6ulYDPOBGGt3snimCHswuIaII1aWNT/TZqvJxrQRQ=";
>      fetchSubmodules = true;
>    };
>  
> +  gameHashes = callPackage ./game-hashes { };

Yeah, that's what I was thinking.

I've made it so that the `gameHashes` update script is separate and can be run independently, but the main `nexusmods-app` update script will also run its "child" update scripts to keep maintenance simple.

I would expect us to _usually_ only need to update `gameHashes` and `vendored/games.json` when updating the actual `nexusmods-app` package. And I'd imagine that we always want to attempt to update those when updating `nexusmods-app`.
