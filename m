From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules.mapAttrsOfSubmodule: init
Date: Wed, 09 Sep 2026 06:46:54 +0000
Message-ID: <561282.rc3965423891@nixpkgs.nixlore.dev>
In-Reply-To: <561282.rc3959915669@nixpkgs.nixlore.dev>
References: <561282@nixpkgs.nixlore.dev> <561282.rc3959915669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561282#discussion_r3965423891
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1601,6 +1601,78 @@ let
>      else
>        f def;
>  
> +  /**
> +    Consume the `options` metadata of the submodules in `attrsOf submodule`.

`map` is already part of the name, so that is not useful to repeat here.
"Mapping the `options` metadata" suggests that it's the only input to the user's function, which is not the case.
"each" is not something that's actually controlled by `mapAttrsOfSubmodule`. It returns an attrset whose values are lazy, so it can not guarantee that each submodule is evaluated. This is the caller's responsibility, if needed at all.
Technically it's the function that gets mapped.

"Consume options" is the right emphasis (and vagueness) for this function, because this is what you actually need it for. It's the one thing `mapAttrs f config.foo` doesn't let you do.

```suggestion
    Consume the `options` metadata of the submodules typed by `attrsOf submodule`.
```
