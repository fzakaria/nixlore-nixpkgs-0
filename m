From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules: slight optimizations to override filtering
Date: Thu, 07 May 2026 15:58:12 +0000
Message-ID: <517603.c4398739003@nixpkgs.nixlore.dev>
In-Reply-To: <517603@nixpkgs.nixlore.dev>
References: <517603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517603#issuecomment-4398739003
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed the fix. Stats diff for a minimal config:
```sh
NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats.json \
  nix-instantiate -I nixpkgs=. --eval -E '
    let nixos = import ./nixos/lib/eval-config.nix {
      modules = [ ./nixos/modules/profiles/minimal.nix
        { fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
          boot.loader.grub.devices = ["/dev/sda"]; } ];
    }; in nixos.config.system.build.toplevel.drvPath
  '
```
```json
{
  "attrset": {
    "lookups": "-4.54%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": null
  },
  "memory": {
    "envs": "-2.33%",
    "list": "-0.98%",
    "sets": null,
    "symbols": null,
    "values": false,
    "total": "-0.63%"
  },
  "speed": {
    "primops": "-1%",
    "functionCalls": "-2.97%",
    "thunksMade": "-1.12%",
    "thunksAvoided": "-2.56%"
  }
}
```
I should disclose that I am getting a different hash for the final derivation. Before:
```
/nix/store/rzg059hyhaj75wg9msjz58yv0arrnyk2-nixos-system-nixos-26.05pre-git.drv
```
After:
```
/nix/store/s6b1b6iyj33zp2l11mvi9m109vmsldrr-nixos-system-nixos-26.05pre-git.drv
```
No clue why, since this should result in the exact same behavior. I wouldn't merge this until we can figure out why.
