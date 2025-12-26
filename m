From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luarocks-packages-updater: fix broken update script; luaPackages: update on 2025-12-24
Date: Fri, 26 Dec 2025 15:04:45 +0000
Message-ID: <474180.c3692986056@nixpkgs.nixlore.dev>
In-Reply-To: <474180@nixpkgs.nixlore.dev>
References: <474180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474180#issuecomment-3692986056
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pretty cool that you improve the script o/
>
> I tried running it and got
>
> ```
> $  nix run .#luarocks-packages-updater
> ...
> $ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:notomo/vusted/v2.5.3
> $ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:manoelcampos/xml2lua/v1.6-2
> updated pkgs/development/lua-modules/generated-packages.nix
> warning: copied large path '/home/teto/nixpkgs/' to the store (185.3 MiB)
> INFO config: searching for tree root using tree-root-file: .git-blame-ignore-revs
> INFO config: tree root: /home/teto/nixpkgs
> INFO formatter | nixf-diagnose: 1 file(s) processed in 20.918289ms
> INFO formatter | keep-sorted: 1 file(s) processed in 12.804338ms
> INFO formatter | nixfmt: 1 file(s) processed in 164.116028ms
> INFO formatter | editorconfig-checker[1]: 1 file(s) processed in 33.518183ms
> traversed 1 files
> emitted 1 files for processing
> formatted 1 files (1 changed) in 254ms
> Traceback (most recent call last):
>   File "/nix/store/0vrfm0dn3jsxv8bbzr5azh2n9q82p0bm-luarocks-packages-updater-0.0.1/bin/.luarocks-packages-updater-wrapped", line 9, in <module>
>     sys.exit(main())
>              ~~~~^^
>   File "/nix/store/0vrfm0dn3jsxv8bbzr5azh2n9q82p0bm-luarocks-packages-updater-0.0.1/lib/python3.13/site-packages/updater.py", line 260, in main
>     editor.run()
>     ~~~~~~~~~~^^
>   File "/nix/store/gqcas6sywx3wmgvkvv2xza0z0gwhgvq6-python3.13-nixpkgs-plugin-update-0.1.0/lib/python3.13/site-packages/nixpkgs_plugin_update/__init__.py", line 966, in run
>     getattr(self, command)(args)
>     ~~~~~~~~~~~~~~~~~~~~~~^^^^^^
>   File "/nix/store/0vrfm0dn3jsxv8bbzr5azh2n9q82p0bm-luarocks-packages-updater-0.0.1/lib/python3.13/site-packages/updater.py", line 115, in update
>     update_plugins(self, args)
>     ~~~~~~~~~~~~~~^^^^^^^^^^^^
>   File "/nix/store/gqcas6sywx3wmgvkvv2xza0z0gwhgvq6-python3.13-nixpkgs-plugin-update-0.1.0/lib/python3.13/site-packages/nixpkgs_plugin_update/__init__.py", line 1224, in update_plugins
>     redirects, updated_plugins = update()
>     ^^^^^^^^^^^^^^^^^^^^^^^^^^
> ValueError: not enough values to unpack (expected 2, got 0)
> ```
That looks like the output that this fixes. That's the message I get on current master and the reason for the PR. I'll check again real quick. But, I had been running it multiple times already with batch updates and single package updates, as well as input file updates to test on smaller subsets etc.

EDIT: yeah, i can recreate that error with current script and don't get it with this PR version.
