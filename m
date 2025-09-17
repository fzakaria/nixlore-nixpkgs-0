From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/modules: add suggestions to invalid option name errors
Date: Wed, 17 Sep 2025 10:02:31 +0000
Message-ID: <442263.rc2354984865@nixpkgs.nixlore.dev>
In-Reply-To: <442263.rc2354941661@nixpkgs.nixlore.dev>
References: <442263@nixpkgs.nixlore.dev> <442263.rc2354941661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442263#discussion_r2354984865
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -303,8 +307,17 @@ let
> [...]
>                      "while evaluating the error message for definitions for `${optText}', which is an option that does not exist"
>                      (addErrorContext "while evaluating a definition from `${firstDef.file}'" (showDefs [ firstDef ]));
> +
> +                prefix' = init (prefix ++ firstDef.prefix);
> +                adj = attrNames (attrByPath prefix' { } options);
> +                adj' = if prefix' == [ ] then remove "_module" adj else adj;
> +                lev = levenshtein (last firstDef.prefix);
> +                closest = if adj' == [ ] then null else head (sort (p: q: lev p < lev q) adj');

It would be helpful to suggest alternatives rather than just the first.
Somehow, I get the following, and I'd be surprised if the next one isn't the intended one (`nginx`)
```
services.ngnix.enable = true;
-> Did you mean `services.guix'?
```

Makes me wonder if a more human-like metric should be used, but that's a research project, not this PR.
More suggestions would be useful.
