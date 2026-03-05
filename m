From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Thu, 05 Mar 2026 09:15:05 +0000
Message-ID: <496253.r3894822878@nixpkgs.nixlore.dev>
In-Reply-To: <496253@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#pullrequestreview-3894822878
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bikeshedding aside there are only 2 things remaining IMO:
1. I'm not convinced by the update script as mentioned above (let's see if someone else has any insight)
2. I just found out that if I set `grammars` (just for the test I changed the default `grammars` argument to  `[ "c" ]`) the runtime directory is correctly created with only one grammar but then if I start `helix-wrapped` (with only the `c` grammar) I get syntax highlighting for all the grammars which doesn't make any sense. Any idea?
```nushell
~/projects/aciceri/nixpkgs〉nix-build -A helix
/nix/store/78i6qmx1zkflrdp5j9dfkjg99hwiqr4m-helix-wrapped
~/projects/aciceri/nixpkgs〉cat result/bin/hx
#! /nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash -e
export HELIX_RUNTIME='/nix/store/j6ib1mqsf0jkmn7vcgy7k34w43526l59-helix-runtime'
exec "/nix/store/z8ncnmv37nvx697g0wmig44pky4330mz-helix-unwrapped-25.07.1/bin/hx"  "$@"
~/projects/aciceri/nixpkgs〉ls /nix/store/j6ib1mqsf0jkmn7vcgy7k34w43526l59-helix-runtime/grammars
╭─────────┬───────────────────────────────────────────────────────────────────────────────┬───────────┬───────────────┬───────────────────╮
│       # │                                     name                                      │   type    │     size      │     modified      │
├─────────┼───────────────────────────────────────────────────────────────────────────────┼───────────┼───────────────┼───────────────────┤
│       0 │ /nix/store/j6ib1mqsf0jkmn7vcgy7k34w43526l59-helix-runtime/grammars/c.so       │ file      │      400.9 kB │ 56 years ago      │
╰─────────┴───────────────────────────────────────────────────────────────────────────────┴───────────┴───────────────┴───────────────────╯
```
But if I start `./result/bin/hx` and open any non c file I get syntax highlighting. Instead if I start `/nix/store/z8ncnmv37nvx697g0wmig44pky4330mz-helix-unwrapped-25.07.1/bin/hx` syntax highlighting doesn't correctly work for any grammar.
