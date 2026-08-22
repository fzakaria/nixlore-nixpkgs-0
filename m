From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Sat, 22 Aug 2026 20:50:58 +0000
Message-ID: <550580.rc3836986734@nixpkgs.nixlore.dev>
In-Reply-To: <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev> <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#discussion_r3836986734
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -19,6 +19,70 @@ let
>      )
>    );
>  
> +  fishFunctions = lib.mapAttrs' (
> +    name: value:
> +    assert !(lib.hasInfix " " name) || throw "Function names cannot have spaces: '${name}'";
> +    assert
> +      !(lib.elem name [

If this is a list straight out of official docs, maybe add a source link for future reference for updates in-line.
