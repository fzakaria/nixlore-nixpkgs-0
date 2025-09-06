From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: minimal fix for the regression of either when used in freeformType
Date: Sat, 06 Sep 2025 08:54:44 +0000
Message-ID: <440459.rc2326681664@nixpkgs.nixlore.dev>
In-Reply-To: <440459.patch.8a5c4598d8cb@nixpkgs.nixlore.dev>
References: <440459@nixpkgs.nixlore.dev> <440459.patch.8a5c4598d8cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440459#discussion_r2326681664
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1453,7 +1453,12 @@ let
>                        headError = {
>                          message = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
>                        };
> -                      value = abort "(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.";
> +                      value = lib.warn ''
> +                        One or more definitions did not pass the type-check of the 'either' type.

```suggestion
                        One or more definitions did not pass the type-check of the 'either' type. This will be an error in Nixpkgs 26.06.
```

Maybe use https://github.com/NixOS/nix.dev/pull/1170
