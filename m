From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `concatMapAttrs` is a bad and slow function
Date: Fri, 05 Jun 2026 17:53:11 +0000
Message-ID: <528515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528515
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function is defined as such:
```nix
  concatMapAttrs = f: v: foldl' mergeAttrs { } (attrValues (mapAttrs f v));
```
But folding and merging on every element is ridiculous. A better version of this would be:
```nix
  betterConcatMapAttrs = f: v: listToAttrs (concatMap (name: f name v.${name}) (attrNames v));
```
While the signature is slightly different (the user creates a list of nameValuePairs instead of a single attrset), it is _much_ faster. I ran both of these on a very large list:

Benchmarking code
```nix
let
  # tested with:
  # NIX_SHOW_STATS=1 nix-instantiate --eval --strict ./benchmark.nix -A oldOutput > /dev/null
  # NIX_SHOW_STATS=1 nix-instantiate --eval --strict ./benchmark.nix -A newOutput > /dev/null
  inherit (builtins)
    attrNames
    attrValues
    concatMap
    foldl'
    genList
    listToAttrs
    mapAttrs
    ;
  mergeAttrs = a: b: a // b;

  benchmark = listToAttrs (
    genList (n: {
      name = toString n;
      value = n;
    }) 100000
  );

  oldFunction = f: v: foldl' mergeAttrs { } (attrValues (mapAttrs f v));
  newFunction = f: v: listToAttrs (concatMap (name: f name v.${name}) (attrNames v));
in
{
  oldOutput = oldFunction (name: value: {
    "${name}-1" = value + 1;
    "${name}-2" = value + 2;
  }) benchmark;

  newOutput = newFunction (name: value: [
    {
      name = "${name}-1";
      value = value + 1;
    }
    {
      name = "${name}-2";
      value = value + 2;
    }
  ]) benchmark;
}
```
The old version took 106 seconds. The new version took 0.4 seconds. Yes, I'm serious. If you're curious, here's a full stats diff between the old and new version:

Percentage stats diff
```json
{
  "attrset": {
    "lookups": "+1999980%",
    "merges": "-100%",
    "mergeCopies": "-100%"
  },
  "list": {
    "concats": false
  },
  "parser": {
    "expressions": null
  },
  "memory": {
    "envs": "-20%",
    "list": "+200%",
    "sets": "-99.89%",
    "symbols": null,
    "values": "+25%",
    "total": "-99.75%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "-20%",
    "thunksMade": "+166.66%",
    "thunksAvoided": "+50%"
  }
}
```
Absolute stats diff
```json
{
{
  "attrset": {
    "lookups": 99999,
    "merges": -200000,
    "mergeCopies": -1250099998
  },
  "list": {
    "concats": false
  },
  "parser": {
    "expressions": 0
  },
  "memory": {
    "envs": -1600000,
    "list": 3200000,
    "sets": -19996799944,
    "symbols": 0,
    "values": 3200016,
    "total": -19991999928
  },
  "speed": {
    "primops": 0,
    "functionCalls": -100000,
    "thunksMade": 500000,
    "thunksAvoided": 99998
  }
}
```
100k more lookups on the new one since we're no longer using mapAttrs, and 50k more thunks for the lists - but we save 100k merges and go from 20.04 gigabytes of memory to 50.67 megabytes. And I think the difference in execution speed speaks for itself.

I'd like to propose deprecating `concatMapAttrs` and recommending users  (there's only 57 in-tree) move to this new function. I like the name `genMultipleAttrs`, but I'm open to alternatives.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528515
