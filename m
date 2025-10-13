From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: add arrayOf type
Date: Mon, 13 Oct 2025 15:17:51 +0000
Message-ID: <451499.rc2426647373@nixpkgs.nixlore.dev>
In-Reply-To: <451499.patch.26b3346c93d1@nixpkgs.nixlore.dev>
References: <451499@nixpkgs.nixlore.dev> <451499.patch.26b3346c93d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451499#discussion_r2426647373
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -766,6 +766,19 @@ let
>            substSubModules = m: nonEmptyListOf (elemType.substSubModules m);
>          };
>  
> +      arrayOf =
> +        elemType: size:
> +        let
> +          list = addCheck (types.listOf elemType) (l: length l == size);

This is unfortunately not working correctly.  Due to the following line in the module system:

`type.check def.value` we only check definitions, not the *final, merged* value.

To properly check the final vale we need to do the check within the merge function of lists.

I would personally make this `listWith { fixedSize ? null, elemType }` and think about the name later.
We already have the `*with` pattern established `attrsWith` `subdmoduleWith` and `deferredModuleWith`, `pathWith` 

So it would be natural to apply this to lists too.
