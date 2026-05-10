From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: several small performance cleanups
Date: Sun, 10 May 2026 21:38:49 +0000
Message-ID: <517802.rc3215567593@nixpkgs.nixlore.dev>
In-Reply-To: <517802.rc3214853705@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev> <517802.rc3214853705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802#discussion_r3215567593
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -184,12 +185,18 @@ rec {
>      :::
>    */
>    mkEnableOption =
> +    let

Sure. With the test case of:
```sh
NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=after.json \
 nix-instantiate -I nixpkgs=. --eval -E '
    let nixos = import ./nixos/lib/eval-config.nix {
      modules = [ ./nixos/modules/profiles/minimal.nix
        { fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
        boot.loader.grub.devices = ["/dev/sda"]; } ];
      }; in nixos.config.system.build.toplevel.drvPath
    '
```
Absolute stats diff:
```json
{
  "attrset": {
    "lookups": -3754,
    "merges": -4118,
    "mergeCopies": -2059
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": 2
  },
  "memory": {
    "envs": -197648,
    "list": 0,
    "sets": -131776,
    "symbols": 0,
    "values": -65872,
    "total": -395296
  },
  "speed": {
    "primops": 0,
    "functionCalls": -2059,
    "thunksMade": -4117,
    "thunksAvoided": -10295
  }
}
```
And with percentages enabled:
```json
{
  "attrset": {
    "lookups": "-0.11%",
    "merges": "-0.65%",
    "mergeCopies": "-0.04%"
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0%"
  },
  "memory": {
    "envs": "-0.19%",
    "list": null,
    "sets": "-0.06%",
    "symbols": null,
    "values": "-0.04%",
    "total": "-0.08%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "-0.04%",
    "thunksMade": "-0.06%",
    "thunksAvoided": "-0.18%"
  }
}
```
-0.65% merges does seem nice - everything else is rather minor. Up to you.
