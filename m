From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.attrsets: performance improvements
Date: Mon, 22 Jun 2026 00:37:20 +0000
Message-ID: <523872.c4763818917@nixpkgs.nixlore.dev>
In-Reply-To: <523872@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872#issuecomment-4763818917
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you run [hsjobeki/nix-eval-diff](https://github.com/hsjobeki/nix-eval-diff) on this pr, or report your own metrics?

For `pkgs.hello`:
```json
{
  "attrset": {
    "lookups": null,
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
    "envs": "-1.82%",
    "list": null,
    "sets": "-0%",
    "symbols": "+0.01%",
    "values": "+0%",
    "total": "-0.11%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "-2.8%",
    "thunksMade": "+0%",
    "thunksAvoided": "-1.46%"
  }
}
```

For a minimal NixOS config:
```sh
NIX_SHOW_STATS_PATH=before.json NIX_SHOW_STATS=1 nix eval --impure --expr '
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
    "lookups": "+0%",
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
    "envs": "-0.18%",
    "list": "+0%",
    "sets": "-0%",
    "symbols": "+0%",
    "values": "+0%",
    "total": "-0.04%"
  },
  "speed": {
    "primops": "+0%",
    "functionCalls": "-0.26%",
    "thunksMade": "+0%",
    "thunksAvoided": "-0.21%"
  }
}
```
