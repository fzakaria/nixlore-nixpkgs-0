From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_carapace_1.3.3_=E2=86=92_1.4.1?=
Date: Fri, 15 Aug 2025 04:44:16 +0000
Message-ID: <431446.c3190596115@nixpkgs.nixlore.dev>
In-Reply-To: <431446@nixpkgs.nixlore.dev>
References: <431446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431446#issuecomment-3190596115
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had previously worked around these carapace incompatibilities as seen [here](https://github.com/nix-community/home-manager/issues/7517#issuecomment-3157299585) by overlaying unstable's nushell package to get what was at the time the current version of 0.105.1. This worked for the time being but then...

[This PR](https://github.com/NixOS/nixpkgs/pull/427953) merged 0.106.1 into master which made its way into nixpkgs-unstable. upon pulling down these updates nushell on unstable updated to 0.106.1 and caused the following erroneous output:

```nushell
.dotfiles on  main [$] via ❄️  impure (nix-shell-env)
 > nu
Warning: nu::parser::deprecated

  ⚠ Flag deprecated.
    ╭─[/nix/store/jal079ngbbkmgq18qrvrb8cgnrwh9xk0-carapace-nushell-config.nu:9:70]
  8 │   # if the current command is an alias, get it's expansion
  9 │   let expanded_alias = (scope aliases | where name == $spans.0 | get -i 0 | get -i expansion)
    ·                                                                      ─┬
    ·                                                                       ╰── get --ignore-errors was deprecated in 0.106.0 and will be removed in a future release.
 10 │
    ╰────
  help: This flag has been renamed to `--optional (-o)` to better reflect its behavior.


.dotfiles on  main [$] via ❄️  impure (nix-shell-env)
 > nu -v
0.106.1

.dotfiles on  main [$] via ❄️  impure (nix-shell-env)
 > carapace --version
carapace-bin 1.3.3
```

I then attempted to overlay nixpkgs-unstable again for carapace to test if 1.4.1 would work with nushell v0.106.1, which I can confirm it does along with @marienz with the following output:

```nushell
.dotfiles on  main [$!] via ❄️  impure (nix-shell-env)
 > nu -v
0.106.1

.dotfiles on  main [$!] via ❄️  impure (nix-shell-env)
 > carapace --version
carapace-bin 1.4.1
```
