From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Remove extra merge operator in meta
Date: Fri, 01 Aug 2025 16:15:53 +0000
Message-ID: <430132.rc2248367204@nixpkgs.nixlore.dev>
In-Reply-To: <430132.patch.60d2cc07ad97@nixpkgs.nixlore.dev>
References: <430132@nixpkgs.nixlore.dev> <430132.patch.60d2cc07ad97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430132#discussion_r2248367204
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -576,66 +576,68 @@ let
> [...]
> -          if config.checkMetaRecursively or false then all (d: d.meta.available or true) references else true
> -        );
> -    };
> +    builtins.removeAttrs res [
> +      (optionalString (res.maintainersPosition == null) "maintainersPosition")
> +      (optionalString (res.teamsPosition == null) "teamsPosition")
> +      (optionalString (pos == null) "position")
> +    ];

You could take advantage of the Nix language feature where [`null` names aren't added to the attrset](https://nix.dev/manual/nix/2.30/language/syntax#attrs-literal).

> In the special case where an attribute name inside of a set declaration evaluates to null (which is normally an error, as null cannot be coerced to a string), that attribute is simply not added to the set:
>
> ```nix
> { ${if foo then "bar" else null} = true; }
> ```

So extracting `maintainersPosition`, `teamsPosition`, and `position` into the `let` block, then doing `${if maintainersPosition == null then null else "maintainersPosition"} = maintainersPosition;` achieves your aim with even fewer of these allocations and removals.
