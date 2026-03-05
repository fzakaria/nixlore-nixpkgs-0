From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Thu, 05 Mar 2026 10:02:09 +0000
Message-ID: <496253.c4003872442@nixpkgs.nixlore.dev>
In-Reply-To: <496253@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#issuecomment-4003872442
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bikeshedding aside there are only 2 things remaining IMO:

> 2. I just found out that if I set `grammars` (just for the test I changed the default `grammars` argument to  `[ "c" ]`) the runtime directory is correctly created with only one grammar but then if I start `helix-wrapped` (with only the `c` grammar) I get syntax highlighting for all the grammars which doesn't make any sense. Any idea?
> 
> ```nushell
> ~/projects/aciceri/nixpkgs〉nix-build -A helix
> /nix/store/78i6qmx1zkflrdp5j9dfkjg99hwiqr4m-helix-wrapped
> ~/projects/aciceri/nixpkgs〉cat result/bin/hx
> #! /nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash -e
> export HELIX_RUNTIME='/nix/store/j6ib1mqsf0jkmn7vcgy7k34w43526l59-helix-runtime'
> exec "/nix/store/z8ncnmv37nvx697g0wmig44pky4330mz-helix-unwrapped-25.07.1/bin/hx"  "$@"
> ~/projects/aciceri/nixpkgs〉ls /nix/store/j6ib1mqsf0jkmn7vcgy7k34w43526l59-helix-runtime/grammars
> ╭─────────┬───────────────────────────────────────────────────────────────────────────────┬───────────┬───────────────┬───────────────────╮
> │       # │                                     name                                      │   type    │     size      │     modified      │
> ├─────────┼───────────────────────────────────────────────────────────────────────────────┼───────────┼───────────────┼───────────────────┤
> │       0 │ /nix/store/j6ib1mqsf0jkmn7vcgy7k34w43526l59-helix-runtime/grammars/c.so       │ file      │      400.9 kB │ 56 years ago      │
> ╰─────────┴───────────────────────────────────────────────────────────────────────────────┴───────────┴───────────────┴───────────────────╯
> ```
> 
> But if I start `./result/bin/hx` and open any non c file I get syntax highlighting. Instead if I start `/nix/store/z8ncnmv37nvx697g0wmig44pky4330mz-helix-unwrapped-25.07.1/bin/hx` syntax highlighting doesn't correctly work for any grammar.


In Nixpkgs
```
nix repl -f .
Nix 2.33.3
Type :? for help.
Loading installable ''...
Added 26498 variables.
AAAAAASomeThingsFailToEvaluate, AMB-plugins, ArchiSteamFarm, AusweisApp2, CHOWTapeModel, ChowCentaur, ChowKick, ChowPhaser, CoinMP, CuboCore, DisnixWebService, EBTKS, EmptyEpsilon, FIL-plugins, Fabric, HentaiAtHome, LAStools, LASzip, LASzip2, LPCNet
... and 26478 more; view with 🦙 
nix-repl> test-helix = helix.override{ grammars=["c"];}            

nix-repl> :b test-helix

This derivation produced the following outputs:
  out -> /nix/store/irma36kgzgll1iahqn0zgkrzx4xclxn5-helix-wrapped
```

We can use `hx --health` to check all Runtime directories

```
/nix/store/irma36kgzgll1iahqn0zgkrzx4xclxn5-helix-wrapped/bin/hx --health
Config file: default
Language file: default
Log file: /Users/dominic/.cache/helix/helix.log
Runtime directories: /Users/dominic/.config/helix/runtime;/nix/store/hszxma35lgjd4difbipzj65cmqqs5gc5-helix-runtime;/nix/store/bkcafv42k6sz6w2pv86bqjm69qlvc3ax-helix-runtime;/nix/store/v4is908pkx63723ki2di781bqpbc055n-helix-unwrapped-25.07.1/bin/runtime
Runtime directory does not exist: /Users/dominic/.config/helix/runtime
Runtime directory does not exist: /nix/store/v4is908pkx63723ki2di781bqpbc055n-helix-unwrapped-25.07.1/bin/runtime
System clipboard provider: pasteboard (pbpaste+pbcopy)
```

helix-unwrapped runtime

```
l /nix/store/bkcafv42k6sz6w2pv86bqjm69qlvc3ax-helix-runtime
Permissions Size User Group Date Modified Name
dr-xr-xr-x     - root wheel  1 Jan  1970  themes
.r--r--r--   50k root wheel  1 Jan  1970  tutor
```

wrapped runtime

```
ls /nix/store/hszxma35lgjd4difbipzj65cmqqs5gc5-helix-runtime/grammars/
Permissions Size User Group Date Modified Name
.r-xr-xr-x  398k root wheel  1 Jan  1970  c.so

# queries of 280 languages 
ls /nix/store/hszxma35lgjd4difbipzj65cmqqs5gc5-helix-runtime/queries | wc -l
280


ls /nix/store/hszxma35lgjd4difbipzj65cmqqs5gc5-helix-runtime/queries/c
Permissions Size User Group Date Modified Name
.r--r--r--  2.6k root wheel  1 Jan  1970  highlights.scm
.r--r--r--  1.4k root wheel  1 Jan  1970  indents.scm
.r--r--r--    69 root wheel  1 Jan  1970  injections.scm
.r--r--r--   769 root wheel  1 Jan  1970  locals.scm
.r--r--r--   562 root wheel  1 Jan  1970  textobjects.scm
```
C Highlight comes from  `/queries/c/highlights.scm`.  In `helix` or `helix.override{ grammars=["c"];}`, queries are copied from src/runtime/queries , so you get syntax highlighting for all  grammars. 

As you comment, 
> FYI technically copying all the queries if useless if we are enabling only a subset of grammars by setting grammars. However I would avoid complicating things further and I would leave it like this.

Only copying a subset of queries based on grammars is simple. However, I do not understand  some edge cases in [upstream](https://github.com/helix-editor/helix/tree/master/runtime/queries)

There are two javascript queries folder, `javascript` and `_javascript`.

```
gdu --summarize  /nix/store/hszxma35lgjd4difbipzj65cmqqs5gc5-helix-runtime/queries
4.4 MiB
```
Anyway, the size of all queries is about 4.4MiB,  bundling all queries is acceptable for me

 

`helix-unwrapped` runtime does not has any `grammars` and `queries`, so no highlight at all.
