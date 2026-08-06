From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: improve implementation of `overrideExisting`
Date: Thu, 06 Aug 2026 22:24:30 +0000
Message-ID: <549843.c5209545488@nixpkgs.nixlore.dev>
In-Reply-To: <549843@nixpkgs.nixlore.dev>
References: <549843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549843#issuecomment-5209545488
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks very sane, but did some testing to validate my intuition.
## Stats diffing

As you mentioned, we see a nice functionCalls improvement.
```json
{
  "attrset": {
    "lookups": "-99.8%",
    "merges": "+99900%",
    "mergeCopies": "+299700%"
  },
  "list": {
    "concats": false
  },
  "parser": {
    "expressions": null
  },
  "memoryBytes": {
    "envs": "-59.23%",
    "list": null,
    "sets": "+46.31%",
    "symbols": null,
    "values": "-65.15%",
    "total": "-26.5%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "-59.98%",
    "thunksMade": "-61.93%",
    "thunksAvoided": "+16.62%"
  }
}
```
## Performance when called multiple times

I slightly modified the benchmarking script to instead call the function a bunch of times, rather than just once. Also used a simpler genList call (which is a builtin).
```nix
let
  lib = import ./lib;
  inherit (builtins)
    all
    deepSeq
    mapAttrs
    intersectAttrs
    ;

  overrideExistingOld = old: new: mapAttrs (name: value: new.${name} or value) old;
  overrideExistingNew = old: new: old // intersectAttrs old new;

  makedata = _: {
    "1" = 0;
    "2" = 1;
    "1823" = 2;
  };

  smalldata = lib.genList makedata 3;
  bigdata = lib.genList makedata 999;
  attrsToOverride = {
    "1" = "a";
    "2" = "b";
    "1823" = "c";
    "1223" = "d";
    "ads;fkjasdlfkja" = "e";
  };
in
{
  old = deepSeq (map (data: overrideExistingOld data attrsToOverride) bigdata) null;
  new = deepSeq (map (data: overrideExistingNew data attrsToOverride) bigdata) null;
  oldS = deepSeq (map (data: overrideExistingOld data attrsToOverride) smalldata) null;
  newS = deepSeq (map (data: overrideExistingNew data attrsToOverride) smalldata) null;
  sanity = all (
    data: overrideExistingOld data attrsToOverride == overrideExistingNew data attrsToOverride
  ) bigdata;
}
```

Results were great.
```json
{
  "attrset": {
    "lookups": "-99.8%",
    "merges": "+99900%",
    "mergeCopies": "+299700%"
  },
  "list": {
    "concats": false
  },
  "parser": {
    "expressions": null
  },
  "memoryBytes": {
    "envs": "-59.22%",
    "list": null,
    "sets": "+46.31%",
    "symbols": null,
    "values": "-65.14%",
    "total": "-26.5%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "-59.98%",
    "thunksMade": "-61.9%",
    "thunksAvoided": "+16.62%"
  }
}
```
(Note that merges are small potatoes. I really did this to run a real-time diff, which you can see in the next section.

## Real-time improvement

I bumped the `bigdata` length up to 99999, and tested my new list version of the benchmark.
```
Benchmark 1: nix eval -f benchmark.nix old
  Time (mean ± σ):     150.5 ms ±   2.9 ms    [User: 109.0 ms, System: 40.4 ms]
  Range (min … max):   144.2 ms … 157.0 ms    50 runs

Benchmark 2: nix eval -f benchmark.nix new
  Time (mean ± σ):     106.5 ms ±   3.1 ms    [User: 71.4 ms, System: 33.2 ms]
  Range (min … max):   101.2 ms … 114.0 ms    50 runs
```

I also ran a real-time diff on the original data, with one big attrset that gets merged into.
```
Benchmark 1: nix eval -f benchmark.nix old
  Time (mean ± σ):     100.9 ms ±   4.1 ms    [User: 66.4 ms, System: 31.3 ms]
  Range (min … max):    94.4 ms … 108.0 ms    50 runs

Benchmark 2: nix eval -f benchmark.nix new
  Time (mean ± σ):      78.2 ms ±   1.8 ms    [User: 51.4 ms, System: 26.8 ms]
  Range (min … max):    75.3 ms …  85.3 ms    50 runs
```

TLDR: LGTM
