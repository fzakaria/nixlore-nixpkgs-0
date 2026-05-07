From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules: slight optimizations to override filtering
Date: Thu, 07 May 2026 10:00:31 +0000
Message-ID: <517603.rc3200566566@nixpkgs.nixlore.dev>
In-Reply-To: <517603.patch.458f969012eb@nixpkgs.nixlore.dev>
References: <517603@nixpkgs.nixlore.dev> <517603.patch.458f969012eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517603#discussion_r3200566566
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1432,16 +1432,24 @@ let
> [...]
>          def: if def.value._type or "" == "override" then def.value.priority else defaultOverridePriority;
> -      highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
>        strip =
>          def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
>      in
> +    defs:
> +    if length defs == 1 then
> +    {

```suggestion
    # Optimize for the singleton case, equivalent to the `else` clause.
    {
```
