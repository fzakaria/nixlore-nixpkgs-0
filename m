From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Mon, 27 Apr 2026 09:18:07 +0000
Message-ID: <512256.rc3146172541@nixpkgs.nixlore.dev>
In-Reply-To: <512256.patch.2488c0d414f9@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev> <512256.patch.2488c0d414f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#discussion_r3146172541
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -360,7 +360,11 @@ let
>                throw ''
>                  ${baseMsg}
>  
> -                It seems as if you're trying to declare an option by placing it into `config' rather than `options'!
> +                It seems that your are providing `config` definitions in a module when no options are declared!
> +
> +                To resolve this, verify that:
> +                - The option is declared in `options', not only defined in `config'.

```suggestion
                - The option is declared in `options' (as options.${optText})
```

This could still read a bit confusing. Especially if you are not familiar with the difference of `declared` and `defined`. Especially if you put your options into config by accident, one could say:

> I have defined my options in config. -> no problem according to the error message.
