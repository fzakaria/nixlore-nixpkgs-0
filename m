From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: add arrayOf type
Date: Mon, 13 Oct 2025 15:14:10 +0000
Message-ID: <451499.rc2426638153@nixpkgs.nixlore.dev>
In-Reply-To: <451499.patch.26b3346c93d1@nixpkgs.nixlore.dev>
References: <451499@nixpkgs.nixlore.dev> <451499.patch.26b3346c93d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451499#discussion_r2426638153
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -766,6 +766,19 @@ let
> [...]
> +          list = addCheck (types.listOf elemType) (l: length l == size);
> +        in
> +        list
> +        // {
> +          description = "fixed-length list of ${toString size} ${
> +            optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType
> +          }";
> +          substSubModules = m: arrayOf (elemType.substSubModules m) size;

please add missing `functor` and type merge semantics. Not sure from the top of my head, what happens if this type would get type-merged.

I think: This would probably create a normal list type.
