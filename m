From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/modules: add suggestions to invalid option name errors
Date: Wed, 17 Sep 2025 09:46:45 +0000
Message-ID: <442263.rc2354941661@nixpkgs.nixlore.dev>
In-Reply-To: <442263.patch.60072f71ab65@nixpkgs.nixlore.dev>
References: <442263@nixpkgs.nixlore.dev> <442263.patch.60072f71ab65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442263#discussion_r2354941661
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

`levenshtein`/`lev` can be slow and indeed I observe multi-second slowdowns for large names in NixOS `services`.

`callPackageWith` solves this problem by first filtering efficiently with `levenshteinAtMost 2`
https://github.com/NixOS/nixpkgs/blob/a48aa7995c23fd89d781cdfdf51196f4395e0473/lib/customisation.nix#L283-L285
Could you apply that here?

Additionally it would be possible to run this approach on sets of a limited size. You could then also pre-compute the distances before doing any sorting, so that it's _n_ `lev` calls instead of O(_n_ log _n_).
This additional solution is nice to have and not required for this PR necessarily.
```bash
time nix eval --impure --expr 'with import ./. {}; (nixos { fileSystems."/".device = "/"; boot.loader.grub.enable = false; services.gitlab-runner-clear-docker-cache.enable = true; }).config.system.build.toplevel.outPath'
```
It's a systemd service, not a NixOS service, but still a realistic example

It ran in 9 seconds, vs 2 without that enable option.
