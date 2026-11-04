From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: further performance cleanups
Date: Wed, 04 Nov 2026 19:59:08 +0000
Message-ID: <583020.rc4472623859@nixpkgs.nixlore.dev>
In-Reply-To: <583020.rc4469597773@nixpkgs.nixlore.dev>
References: <583020@nixpkgs.nixlore.dev> <583020.rc4469597773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020#discussion_r4472623859
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -856,10 +845,19 @@ let
> [...]
> -              inherit config;
> +              config =
> +                if isAttrs config then
> +                  config
> +                else
> +                  throw (
> +                    messages.non_attrs_config {
> +                      inherit config prefix;

My test case, which I landed at `./source/test-push-down-non-attrs-nested.nix` due to `.gitignore` making that convenient.

```nix
{ lib, ... }:

{
  options.a.b.c = lib.mkOption { type = lib.types.int; };
  config.a.b = lib.mkIf true true;
}
```

Run this with 
```
nix-instantiate --eval --strict -E 'import ./lib/tests/modules/default.nix { modules = [ ./source/test-push-down-non-attrs-nested.nix ]; }' -A config.a.b.c
```

On master and https://github.com/NixOS/nixpkgs/commit/7e30e5e2408fc4ac840b57b95a227ac44394091b (parent commit)
```
       error: In module `/home/philip/Code/github.com/philiptaron/nixpkgs/.claude/worktrees/lib.modules/source/test-push-down-non-attrs-nested.nix', you're trying to define a value of type `bool'
       rather than an attribute set for the option
       `a.b'!

       This usually happens if `a.b' has option
       definitions inside that are not matched. Please check how to properly define
       this option by e.g. referring to `man 5 configuration.nix'!
```

On https://github.com/NixOS/nixpkgs/commit/4c3871464d512d38765811756583406b51174fcc

```
       error: In module `/home/philip/Code/github.com/philiptaron/nixpkgs/.claude/worktrees/lib.modules/source/test-push-down-non-attrs-nested.nix', you're trying to define a value of type `bool'
       rather than an attribute set for the option
       `a'!

       This usually happens if `a' has option
       definitions inside that are not matched. Please check how to properly define
       this option by e.g. referring to `man 5 configuration.nix'!
```

Note that the path has dropped the `a.b` to just `a`.
