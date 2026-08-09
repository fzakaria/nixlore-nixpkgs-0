From: "preprocessor" <preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Sun, 09 Aug 2026 07:21:29 +0000
Message-ID: <550580.rc3743011625@nixpkgs.nixlore.dev>
In-Reply-To: <550580.rc3741664710@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev> <550580.rc3741664710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#discussion_r3743011625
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

I have [added assertions](https://github.com/NixOS/nixpkgs/commit/58aa6a8732c4bfc7866f1c814fc096e3eb537953#diff-e643907e997ff11fbccddd7dacf176032a320f26f8313eb4b18f435597dca2b0R24) to prevent invalid filenames and function names.

I have also removed the need to split the string at all and the entire value will be used
