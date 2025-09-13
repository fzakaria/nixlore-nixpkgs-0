From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-image-renderer: 3.12.7 -> 4.0.14
Date: Sat, 13 Sep 2025 21:07:23 +0000
Message-ID: <442687.rc2346955589@nixpkgs.nixlore.dev>
In-Reply-To: <442687.rc2346904086@nixpkgs.nixlore.dev>
References: <442687@nixpkgs.nixlore.dev> <442687.rc2346904086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442687#discussion_r2346955589
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-image-renderer/package.nix b/pkgs/by-name/gr/grafana-image-renderer/package.nix
> @@ -14,18 +14,18 @@
> [...]
>  
>    offlineCache = fetchYarnDeps {
>      yarnLock = src + "/yarn.lock";
> -    hash = "sha256-lV+4r+5E55J4H1zl05SimxIhGVD/PvEkIr3j1yhZS4o=";
> +    hash = "sha256-xZrIoQlPeyGTbFRUQ0M8Tc6YpzsC5IACW0bbZ+HnsOQ=";
>    };
>  
>    packageJSON = ./package.json;

That's wrong, it reads information at evaluation time from it. Otherwise it tries to do so from the source, which is IFD (and thus not a good idea and forbidden on Hydra):

```
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/ma27/Projects/nixpkgs/lib/customisation.nix:316:7:
          315|     if missingArgs == { } then
          316|       makeOverridable f allArgs
             |       ^
          317|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while calling the 'isAttrs' builtin
         at /home/ma27/Projects/nixpkgs/lib/customisation.nix:182:10:
          181|       in
          182|       if isAttrs result then
             |          ^
          183|         result

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: cannot build '/nix/store/sc2986330vbckwyb1k4bs2b2vllj7fhi-source.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
```
