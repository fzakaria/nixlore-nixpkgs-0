From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib: remove assertMsg, throwIf, and throwIfNot usage
Date: Sun, 31 May 2026 15:44:04 +0000
Message-ID: <524523.rc3330491605@nixpkgs.nixlore.dev>
In-Reply-To: <524523.patch.bb50241c6057@nixpkgs.nixlore.dev>
References: <524523@nixpkgs.nixlore.dev> <524523.patch.bb50241c6057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524523#discussion_r3330491605
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -680,8 +679,11 @@ let
>            config = addFreeformType (addMeta (m.config or { }));
>          }
>      else
> -      # shorthand syntax
> -      throwIfNot (isAttrs m) "module ${file} (${key}) does not look like a module." {
> +    # shorthand syntax
> +    if !(isAttrs m) then

[nit]

```suggestion
    if !isAttrs m then
```
