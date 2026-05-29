From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types.nullOr: implement v2 check & merge
Date: Fri, 29 May 2026 16:43:23 +0000
Message-ID: <525519.c4577636095@nixpkgs.nixlore.dev>
In-Reply-To: <525519@nixpkgs.nixlore.dev>
References: <525519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525519#issuecomment-4577636095
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diffing `pkgs.hello`:
```json
{
  "attrset": {
    "lookups": "+3.12%",
    "merges": "+1.64%",
    "mergeCopies": "+0.02%"
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0.05%"
  },
  "memory": {
    "envs": "+1.43%",
    "list": "+0.42%",
    "sets": "+0.25%",
    "symbols": "+0%",
    "values": "+0.53%",
    "total": "+0.39%"
  },
  "speed": {
    "primops": "-0.03%",
    "functionCalls": "+1.29%",
    "thunksMade": "+1.43%",
    "thunksAvoided": "+0.14%"
  }
}
```
This impacts normal packages because of NixOS typechecks being run for `lib.systems.elaborate` - which is actually performed 70 times on every eval of nixpkgs for every system in `lib.platforms`. I've got another PR up that makes that no longer use the NixOS module system - but since that one hasn't landed yet, it's still impactful.

Comparing a minimal NixOS system made with:
```
❯ NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=after.json \
      nix-instantiate -I nixpkgs=. --eval -E '
      let nixos = import ./nixos/lib/eval-config.nix {
        modules = [ ./nixos/modules/profiles/minimal.nix
          { fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
            boot.loader.grub.devices = ["/dev/sda"]; } ];
      }; in nixos.config.system.build.toplevel.drvPath'
```
We can see a similar diff:
```json
{
  "attrset": {
    "lookups": "+1.56%",
    "merges": "+1.96%",
    "mergeCopies": "+0.11%"
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0%"
  },
  "memory": {
    "envs": "+0.61%",
    "list": "+0.43%",
    "sets": "+0.94%",
    "symbols": "+0%",
    "values": "+0.78%",
    "total": "+0.81%"
  },
  "speed": {
    "primops": "-0.56%",
    "functionCalls": "+0.36%",
    "thunksMade": "+1%",
    "thunksAvoided": "+0.1%"
  }
}
```
Less primops is just `length`, but `length` is O(1).

Taking a look at performance improvements now.
