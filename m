From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: add license to be in complaince
Date: Wed, 07 Jan 2026 14:17:48 +0000
Message-ID: <477742.c3719095085@nixpkgs.nixlore.dev>
In-Reply-To: <477742@nixpkgs.nixlore.dev>
References: <477742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477742#issuecomment-3719095085
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As CI already points out, this breaks eval and will prevent hydra from building everything - all darwin users will have to rebuild the world every 2 weeks.
> 
> ```
>        error: Package ‘apple-sdk-14.4’ in /nix/store/rqv586g486jhg3s61x71b27cahi9b8bn-source/pkgs/by-name/ap/apple-sdk/package.nix:108 has an unfree license (‘apple-developer-program’), refusing to evaluate.
> 
>        a) To temporarily allow unfree packages, you can use an environment variable
>           for a single invocation of the nix tools.
> 
>             $ export NIXPKGS_ALLOW_UNFREE=1
> 
>           Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
>                 then pass `--impure` in order to allow use of environment variables.
> 
>        b) For `nixos-rebuild` you can set
>          { nixpkgs.config.allowUnfree = true; }
>        in configuration.nix to override this.
> 
>        Alternatively you can configure a predicate to allow specific packages:
>          { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
>              "apple-sdk"
>            ];
>          }
> 
>        c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
>          { allowUnfree = true; }
>        to ~/.config/nixpkgs/config.nix.
> Command exited with non-zero status 1
> Attribute eval done [18103104KB max resident, 0m 16.87ss elapsed] nix-instantiate --eval --strict --json --show-trace /nix/store/rqv586g486jhg3s61x71b27cahi9b8bn-source/ci/eval/attrpaths.nix -A paths -I /nix/store/rqv586g486jhg3s61x71b27cahi9b8bn-source --argstr extraNixpkgsConfigJson {} --option restrict-eval true --option allow-import-from-derivation false --option eval-system x86_64-darwin
> error: Cannot build '/nix/store/g840ahxd3m50hg86wb6zpbz1vnqxxv9g-attrpaths-superset.json.drv'.
> ```

Someone did point this out already over at matrix, however I am not sure if it's uncopyrightable/fair use to use API Stubs or Headers. There was a [case discussed in matrix](https://matrix.to/#/!lheuhImcToQZYTQTuI:nixos.org/$KaHGV6ZN4I3mdHUI7Zg_KalpNATuLCSQkbIisIr5bxA?via=nixos.org&via=matrix.org&via=nixos.dev) `Google LLC v. Oracle America` the court stated it was "fair use" using the Java SE API. Which relates to the previous discussions about this over at RFC: 
- https://github.com/NixOS/rfcs/pull/185#discussion_r2009169668
- https://github.com/NixOS/rfcs/pull/185#issuecomment-2743454971
But however I am a bit skeptical about this being potentially legal issue and what we have done in the past to handle these sort of legal issues.

There is conversations atm going on in the [matrix starting here](https://matrix.to/#/!lheuhImcToQZYTQTuI:nixos.org/$oQ089BTMEDaHeYSfAl5qfSOOJBnwLB9js8XlPe9pNrQ?via=nixos.org&via=matrix.org&via=nixos.dev)
