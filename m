From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: Refactor with an eye for performance
Date: Wed, 15 Jul 2026 13:39:03 +0000
Message-ID: <525094.c4981220166@nixpkgs.nixlore.dev>
In-Reply-To: <525094@nixpkgs.nixlore.dev>
References: <525094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525094#issuecomment-4981220166
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are no-op refactors for lib functions. But yes, numbers are nice.

Running this command on a minimal config before/after:
```
NIX_SHOW_STATS_PATH=after.json NIX_SHOW_STATS=1 nix eval --impure --expr '
  let nixos = import ./nixos/lib/eval-config.nix {
    modules = [ ./nixos/modules/profiles/minimal.nix
      { fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
        boot.loader.grub.devices = ["/dev/sda"]; } ];
  }; in nixos.config.system.build.toplevel
  '
```
```json
{
  "attrset": {
    "lookups": "-0.1%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": null
  },
  "memoryBytes": {
    "envs": "-0.05%",
    "list": "-0.12%",
    "sets": null,
    "symbols": "+0%",
    "values": false,
    "total": "-0.02%"
  },
  "speed": {
    "primops": "-0.01%",
    "functionCalls": "-0.11%",
    "thunksMade": "-0.04%",
    "thunksAvoided": "-0.04%"
  }
}
```
Minor wins, but wins regardless that will scale depending on the number of services used.
