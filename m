From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nexusmods-app: 0.14.3 -> 0.15.2
Date: Mon, 18 Aug 2025 13:31:50 +0000
Message-ID: <433654.rc2282407025@nixpkgs.nixlore.dev>
In-Reply-To: <433654.patch.ba60a124f4ad@nixpkgs.nixlore.dev>
References: <433654@nixpkgs.nixlore.dev> <433654.patch.ba60a124f4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433654#discussion_r2282407025
X-GitHub-Login: corngood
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

I don't think `gameHashes.updateScript` will be found by the update bot, since it's not a top level package, and I don't think you can trick it into recursing here.

I guess in theory you could call it from `nexusmods-app.updateScript`, but I don't think that'll work properly for committing the update in the bot or update.nix.
