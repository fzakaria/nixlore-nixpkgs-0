From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_carapace_1.3.3_=E2=86=92_1.4.1?=
Date: Fri, 15 Aug 2025 04:51:56 +0000
Message-ID: <431446.c3190605044@nixpkgs.nixlore.dev>
In-Reply-To: <431446@nixpkgs.nixlore.dev>
References: <431446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431446#issuecomment-3190605044
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional information, when reverting both nushell and carapace to the versions contained in nixpkgs-25.05 the following erroneous output is displayed:

```nushell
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


~
 > nu -v
0.104.0

~
 > carapace --version
carapace-bin 1.3.3
```

It does appear that both carapace and nushell need to be backported to nixpkgs-25.05 in order to resolve this issue as well as the issue pertaining to the lack of carapace suggestions with those versions
