From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Thu, 05 Mar 2026 10:31:52 +0000
Message-ID: <496253.c4004058456@nixpkgs.nixlore.dev>
In-Reply-To: <496253@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#issuecomment-4004058456
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. I'm not convinced by the update script as mentioned above (let's see if someone else has any insight)

@aciceri 

Below are full steps how I test updateScript
1. change `helix-unwrapped` version to "1.1.1" and set random fetchFromGitHub/cargo hash
3. delete `pkgs/by-name/he/helix/grammars.json`
4. in Nixpkgs, run `nix-shell maintainers/scripts/update.nix --argstr package helix`

```
nix-shell maintainers/scripts/update.nix --argstr package helix
this derivation will be built:
  /nix/store/xm6m3qapj8zmbmszq5pg2wlir0xh449x-packages.json.drv
building '/nix/store/xm6m3qapj8zmbmszq5pg2wlir0xh449x-packages.json.drv'...

Going to be running update for following packages:
 - helix-wrapped

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - helix-wrapped: UPDATING ...
 - helix-wrapped: DONE.

Packages updated!
```

All related file are correctly changed and created.

> Rethinking about this I'm not sure it's correct, let's say that 25.07.2 is out now, if the update script is executed only for helix-unwrapped then helix will end by using its source with the grammars versions from the 25.07.1.

> This situation can really happen if @r-ryantm bumps helix-unwrapped but not helix.

> Frankly I don't know how I would solve it, have to think about it. 

Only `helix` has  `updateScript` now,   [helix-unwrapped version] and [helix lockedGrammar json] are updated at the same time

> Perhaps it should be the helix-unwrapped's update script which updates also the helix/grammars.json file?

I prefer keeping the `update script` and `grammars.json` in the same folder, which keeps things simpler and avoids changing directories. Since `grammars.json` is in the `helix` folder, the `update script` should also live in the `wrapped helix`. `helix` version is` inherit (helix-unwrapped) version`, so this is conceptually correct.
