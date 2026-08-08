From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Sat, 08 Aug 2026 21:15:55 +0000
Message-ID: <550580.rc3741667401@nixpkgs.nixlore.dev>
In-Reply-To: <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev> <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#discussion_r3741667401
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -19,6 +19,22 @@ let
>      )
>    );
>  
> +  fishFunctions = lib.mapAttrs' (
> +    name: value:
> +    let
> +      fileName = lib.elemAt (lib.splitString " " name) 0;
> +      body = if lib.isPath value then lib.readFile value else value;

`isPath` is wrong here. It does not check for the same things as `lib.types.path.check`, which must be used when segregating a polymorphic NixOS option.
