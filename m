From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sun, 31 Aug 2025 14:17:54 +0000
Message-ID: <426687.rc2312481904@nixpkgs.nixlore.dev>
In-Reply-To: <426687.rc2312034312@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.rc2312034312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312481904
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,197 @@
> [...]
> +    environmentFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = ''
> +        The environment file to use when starting Memos.
> +
> +        ::: {.note}
> +        By default, generated from {option}`services.memos.settings`.
> +        :::

> I kept the second suggested change, and removed the `defaultText`

Sorry for the confusion:

If the option declares a non-static `default`, then we **must** also declare `defaultText`. If we don't declare `defaultText`, the docs will evaluate `default` and render it as the documented default value.

There are two solutions here:

- Don't pass `default` to `mkOption` and instead define an undocumented default via a `mkOptionDefault` config definition.
- Pass both `default` and `defaultText` to `mkOption`

It's fine to have an undocumented default if the `description` makes the default clear. Although, my personal preference is _usually_ to use the standard `default` and `defaultText` attributes for defining and documenting the default. That said, I can see why you'd prefer a **note** admonition to the usual *default* field.

Entirely up to you.
