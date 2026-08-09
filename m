From: "preprocessor" <preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Sun, 09 Aug 2026 07:22:31 +0000
Message-ID: <550580.rc3743013847@nixpkgs.nixlore.dev>
In-Reply-To: <550580.rc3741667401@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev> <550580.rc3741667401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#discussion_r3743013847
X-GitHub-Login: preprocessor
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

I have removed the path option type as the more I thought about this the less sense that made to me
