From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/modules: deprecate 'mkAliasIfDef'
Date: Fri, 12 Dec 2025 14:03:27 +0000
Message-ID: <470154.rc2614319524@nixpkgs.nixlore.dev>
In-Reply-To: <470154.patch.6ca8927eb02a@nixpkgs.nixlore.dev>
References: <470154@nixpkgs.nixlore.dev> <470154.patch.6ca8927eb02a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470154#discussion_r2614319524
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1540,9 +1541,23 @@ let
> [...]
> +
> +    `option`
> +    :  A module system option to check
> +
> +    `value`
> +    :  Any value to return as a definition if the option is defined
> +  */
> +  whenOptionDefined = option: mkIf (isOption option && option.isDefined);

This has a silent failure mode. That's really bad!

```suggestion
  whenOptionDefined = option: mkIf (option.isDefined);
```

But that doesn't pass the Fairbairn threshold anymore.

Should we remove the whole thing? Add a safer version of the helper functions that would call it?
