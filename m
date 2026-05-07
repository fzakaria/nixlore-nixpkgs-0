From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Thu, 07 May 2026 02:56:10 +0000
Message-ID: <516854.rc3198693963@nixpkgs.nixlore.dev>
In-Reply-To: <516854.rc3198152436@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev> <516854.rc3198152436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3198693963
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1240,6 +1240,42 @@ in
> [...]
> +      __structuredAttrs = true;
> +      strictDeps = true;
> +      src = fetchFromGitHub {
> +        owner = "BirdeeHub";
> +        repo = "tomlua";
> +        tag = "v${finalAttrs.version}";
> +        hash = "sha256-kdvMDU6pkB/AEmUKlcKyNLMgWbLC6A4454UnA+WlDkM=";
> +      };

Ok. So, hopefully that handles auto-updating? Seems to work when I test it.

```bash
nix run .\#nix-update -- luajit.pkgs.tomlua
$ nix-instantiate --eval --json --strict /nix/store/rypshmpvj10jz4arcbvd5advfa32d0wq-nix-update-1.15.0/lib/python3.13/site-packages/nix_update/eval.nix --argstr importPath /home/birdee/Projects/nixpkgs --argstr attribute '["luajit", "pkgs", "tomlua"]' --arg isFlake false --arg sanitizePositions true
warning: unknown setting 'eval-cores'
warning: unknown setting 'lazy-trees'
fetch https://github.com/BirdeeHub/tomlua/releases.atom
$ git diff --color=never --word-diff=porcelain -- /home/birdee/Projects/nixpkgs/pkgs/development/lua-modules/tomlua/default.nix
Update 1.1.4 -> 1.1.4 in /home/birdee/Projects/nixpkgs/pkgs/development/lua-modules/tomlua/default.nix
$ nix-build --expr 'let src = (import "/home/birdee/Projects/nixpkgs" (if (builtins.hasAttr "config" (builtins.functionArgs (import "/home/birdee/Projects/nixpkgs"))) then { config.checkMeta = false; overlays = []; } else { }))."luajit"."pkgs"."tomlua".src; in (src.overrideAttrs or (f: src // f src)) (_: { outputHash = ""; outputHashAlgo = "sha256"; })' --extra-experimental-features 'flakes nix-command'
Package maintainers:
  - birdee (@BirdeeHub)
$ git -C /home/birdee/Projects/nixpkgs diff -- /home/birdee/Projects/nixpkgs/pkgs/development/lua-modules/tomlua
No changes detected, skipping remaining steps
```

I also tried downgrading it to 1.1.3 and running it to make sure it works correctly.

```bash
nix run .\#nix-update -- luajit.pkgs.tomlua
warning: Git tree '/home/birdee/Projects/nixpkgs' has uncommitted changes
$ nix-instantiate --eval --json --strict /nix/store/rypshmpvj10jz4arcbvd5advfa32d0wq-nix-update-1.15.0/lib/python3.13/site-packages/nix_update/eval.nix --argstr importPath /home/birdee/Projects/nixpkgs --argstr attribute '["luajit", "pkgs", "tomlua"]' --arg isFlake false --arg sanitizePositions true
warning: unknown setting 'eval-cores'
warning: unknown setting 'lazy-trees'
fetch https://github.com/BirdeeHub/tomlua/releases.atom
Update 1.1.3 -> 1.1.4 in /home/birdee/Projects/nixpkgs/pkgs/development/lua-modules/tomlua/default.nix
$ nix-build --expr 'let src = (import "/home/birdee/Projects/nixpkgs" (if (builtins.hasAttr "config" (builtins.functionArgs (import "/home/birdee/Projects/nixpkgs"))) then { config.checkMeta = false; overlays = []; } else { }))."luajit"."pkgs"."tomlua".src; in (src.overrideAttrs or (f: src // f src)) (_: { outputHash = ""; outputHashAlgo = "sha256"; })' --extra-experimental-features 'flakes nix-command'
Package maintainers:
  - birdee (@BirdeeHub)
$ git -C /home/birdee/Projects/nixpkgs diff -- /home/birdee/Projects/nixpkgs/pkgs/development/lua-modules/tomlua
```

It gave the above and updated the package back to the version currently shown.

So, it works.
