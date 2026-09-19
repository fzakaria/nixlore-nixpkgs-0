From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/command-not-found: crashes with missing programs.sqlite on flake-based setups
Date: Sat, 19 Sep 2026 17:09:57 +0000
Message-ID: <564286.c5743786823@nixpkgs.nixlore.dev>
In-Reply-To: <564286@nixpkgs.nixlore.dev>
References: <564286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564286#issuecomment-5743786823
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some recent nixpkgs change made it so that dbPath is accessed/checked at eval time

Yes, it looks like it is caused by c5ba1a0b3a2bf7a2851fea6368baf12ee688163f / #556219 specifically, though I'm not exactly sure what the behavior of `escapeShellArg` should be when given a store path that doesn't exist.  cc @rhendric
Specifiaclly when it's a store path it seems pretty safe to assume it won't exist in the future either, so I see the logic in failing at eval time if the path is guaranteed to be inaccessible at runtime. (Though the [runtime error handling](https://github.com/NixOS/nixpkgs/blob/c8ccf87ca64695ccfc74f260f54d3e25a096f5f6/nixos/modules/programs/command-not-found/command-not-found.pl#L13) certainly seems more user-friendly in this case.)

Git bisect log FWIW
```
ivan@tobati:~/nixops/aij/unstable$ git bisect log
# bad: [418b4364809447c9bce66e1e52ce0a194e7b4160] lib.escapeShellArg: handle paths (#556219)
# good: [7a1ebacb35eba7648fc5bb28020dc0ee76a21d5c] cliproxyapi: 7.2.146 -> 7.3.2 (#563283)
git bisect start '--first-parent' '418b4364809447c9bce66e1e52ce0a194e7b4160' '7a1ebacb35eba7648fc5bb28020dc0ee76a21d5c'
# good: [a98d8d9a0ed996aa98918b2fa550d7bbbb6ffb5f] c3c: 0.8.3 -> 0.8.4 (#562438)
git bisect good a98d8d9a0ed996aa98918b2fa550d7bbbb6ffb5f
# good: [3a8d0b585ebdc1401b9e21e70c41936e59ca5421] solarus: 2.1.3 -> 2.1.4 (#563571)
git bisect good 3a8d0b585ebdc1401b9e21e70c41936e59ca5421
# good: [da9adc750dff63535a2414b6a0e6c0306d4106ba] jdt-language-server: 1.60.0 -> 1.61.0 (#563041)
git bisect good da9adc750dff63535a2414b6a0e6c0306d4106ba
# good: [6996432dc165e3e68ce90148c15d7d439dfe4a6c] brows: init at 0.13 (#561150)
git bisect good 6996432dc165e3e68ce90148c15d7d439dfe4a6c
# good: [39c64ab63e8db1b4debc3ca5ed9fbe41a6a5743a] go_1_25,buildGo125Module: drop (#563177)
git bisect good 39c64ab63e8db1b4debc3ca5ed9fbe41a6a5743a
# good: [c09b88d0ab46df89de0b7be4417aa4e3e9316552] cri-o-unwrapped: 1.36.5 -> 1.37.0 (#563613)
git bisect good c09b88d0ab46df89de0b7be4417aa4e3e9316552
# first 'bad' commit: [418b4364809447c9bce66e1e52ce0a194e7b4160] lib.escapeShellArg: handle paths (#556219)
```
Using this script
```
ivan@tobati:~/nixops/aij/unstable$ cat ../564286-test.sh
#!/usr/bin/env bash

# Repro for https://github.com/NixOS/nixpkgs/issues/564286
# Run from nixpkgs clone

set -euo pipefail

CURRENT_COMMIT=$(git rev-parse HEAD)

nh os build .. --override-input unstable "github:NixOS/nixpkgs/${CURRENT_COMMIT}"
```
