From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] lib.fileset: Optimise source filters
Date: Thu, 06 Aug 2026 13:53:05 +0000
Message-ID: <549885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Optimise fileset performance. Found these as the root cause (~9% CPU time) of slow eval in a very large monorepo.

Benchmarked with the following Nix expression:
```nix
{
  lib ? import ./lib,
  pkgsDir ? ./pkgs,
}:
let
  fs = lib.fileset;
in
{
  unions = builtins.length (
    fs.toList (
      fs.unions (
        lib.mapAttrsToList (name: _: fs.fileFilter (f: f.hasExt "nix") (pkgsDir + "/by-name/${name}")) (
          builtins.readDir (pkgsDir + "/by-name")
        )
      )
    )
  );

  union-overlap = builtins.length (
    fs.toList (
      fs.union (fs.fileFilter (f: f.hasExt "nix") pkgsDir) (fs.fileFilter (f: f.hasExt "md") pkgsDir)
    )
  );

  to-source =
    (fs.toSource {
      root = pkgsDir;
      fileset = fs.fileFilter (f: f.hasExt "nix") pkgsDir;
    }).outPath;
}
```
The numbers:
- `unions`
  - Before
```json
{
  "cpuTime": 0.3081420063972473,
  "envs": {
    "bytes": 21146528,
    "elements": 1350461,
    "number": 1292855
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 63392192
  },
  "list": {
    "bytes": 2055768,
    "concats": 29519,
    "elements": 256971
  },
  "nrAvoided": 1767397,
  "nrExprs": 8475,
  "nrFunctionCalls": 1127497,
  "nrLookups": 42033,
  "nrOpUpdateValuesCopied": 1,
  "nrOpUpdates": 2,
  "nrPrimOpCalls": 889742,
  "nrThunks": 826846,
  "sets": {
    "bytes": 8260864,
    "elements": 330883,
    "number": 123614
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 24,
    "Env": 8,
    "Value": 16
  },
  "symbols": {
    "bytes": 315924,
    "number": 27622
  },
  "time": {
    "cpu": 0.3081420063972473,
    "gc": 0.001,
    "gcFraction": 0.0032452569894376245
  },
  "values": {
    "bytes": 21626560,
    "number": 1351660
  }
}
```
  - After
```json
{
  "cpuTime": 0.27952098846435547,
  "envs": {
    "bytes": 11342904,
    "elements": 712252,
    "number": 705611
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 36675776
  },
  "list": {
    "bytes": 1654120,
    "concats": 29519,
    "elements": 206765
  },
  "nrAvoided": 831137,
  "nrExprs": 8511,
  "nrFunctionCalls": 642184,
  "nrLookups": 42033,
  "nrOpUpdateValuesCopied": 1,
  "nrOpUpdates": 2,
  "nrPrimOpCalls": 436511,
  "nrThunks": 447401,
  "sets": {
    "bytes": 6913056,
    "elements": 280677,
    "number": 100926
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 24,
    "Env": 8,
    "Value": 16
  },
  "symbols": {
    "bytes": 315916,
    "number": 27622
  },
  "time": {
    "cpu": 0.27952098846435547,
    "gc": 0.0,
    "gcFraction": 0.0
  },
  "values": {
    "bytes": 11514672,
    "number": 719667
  }
}
```
- `union-overlap`
  - Before
```json
{
  "cpuTime": 0.6730189919471741,
  "envs": {
    "bytes": 39481728,
    "elements": 2510838,
    "number": 2424378
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 121250608
  },
  "list": {
    "bytes": 3410352,
    "concats": 37367,
    "elements": 426294
  },
  "nrAvoided": 3203142,
  "nrExprs": 8475,
  "nrFunctionCalls": 2137907,
  "nrLookups": 57449,
  "nrOpUpdateValuesCopied": 1,
  "nrOpUpdates": 2,
  "nrPrimOpCalls": 1633910,
  "nrThunks": 1405790,
  "sets": {
    "bytes": 18685320,
    "elements": 745614,
    "number": 281479
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 24,
    "Env": 8,
    "Value": 16
  },
  "symbols": {
    "bytes": 554720,
    "number": 45434
  },
  "time": {
    "cpu": 0.6730189919471741,
    "gc": 0.002,
    "gcFraction": 0.002971684341646308
  },
  "values": {
    "bytes": 38984576,
    "number": 2436536
  }
}
```
  - After
```json
{
  "cpuTime": 0.6428729891777039,
  "envs": {
    "bytes": 33985664,
    "elements": 2167334,
    "number": 2080874
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 112366384
  },
  "list": {
    "bytes": 3410352,
    "concats": 37367,
    "elements": 426294
  },
  "nrAvoided": 2046708,
  "nrExprs": 8511,
  "nrFunctionCalls": 1880279,
  "nrLookups": 57448,
  "nrOpUpdateValuesCopied": 1,
  "nrOpUpdates": 2,
  "nrPrimOpCalls": 1164594,
  "nrThunks": 1194212,
  "sets": {
    "bytes": 18685320,
    "elements": 745614,
    "number": 281479
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 24,
    "Env": 8,
    "Value": 16
  },
  "symbols": {
    "bytes": 554712,
    "number": 45434
  },
  "time": {
    "cpu": 0.6428729891777039,
    "gc": 0.002,
    "gcFraction": 0.0031110344246352483
  },
  "values": {
    "bytes": 35599328,
    "number": 2224958
  }
}
```
- `to-source`
  - Before
```json
{
  "cpuTime": 1.456470012664795,
  "envs": {
    "bytes": 34287704,
    "elements": 2180647,
    "number": 2105316
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 161283136
  },
  "list": {
    "bytes": 4946984,
    "concats": 21,
    "elements": 618373
  },
  "nrAvoided": 3795931,
  "nrExprs": 9418,
  "nrFunctionCalls": 1801806,
  "nrLookups": 321852,
  "nrOpUpdateValuesCopied": 85876,
  "nrOpUpdates": 74708,
  "nrPrimOpCalls": 2458268,
  "nrThunks": 2046936,
  "sets": {
    "bytes": 18464560,
    "elements": 745018,
    "number": 272678
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 24,
    "Env": 8,
    "Value": 16
  },
  "symbols": {
    "bytes": 555268,
    "number": 45490
  },
  "time": {
    "cpu": 1.456470012664795,
    "gc": 0.003,
    "gcFraction": 0.0020597746427412694
  },
  "values": {
    "bytes": 49515296,
    "number": 3094706
  }
}
```
  - After
```json
{
  "cpuTime": 1.4617420434951782,
  "envs": {
    "bytes": 34108968,
    "elements": 2169476,
    "number": 2094145
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 153570368
  },
  "list": {
    "bytes": 4946984,
    "concats": 21,
    "elements": 618373
  },
  "nrAvoided": 3701579,
  "nrExprs": 9454,
  "nrFunctionCalls": 1790635,
  "nrLookups": 321852,
  "nrOpUpdateValuesCopied": 85876,
  "nrOpUpdates": 74708,
  "nrPrimOpCalls": 2411092,
  "nrThunks": 1913885,
  "sets": {
    "bytes": 18464560,
    "elements": 745018,
    "number": 272678
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 24,
    "Env": 8,
    "Value": 16
  },
  "symbols": {
    "bytes": 555260,
    "number": 45490
  },
  "time": {
    "cpu": 1.4617420434951782,
    "gc": 0.002,
    "gcFraction": 0.0013682304678175575
  },
  "values": {
    "bytes": 47386480,
    "number": 2961655
  }
}
```
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549885
base-commit: 308df7a3a2a88e9b1fd6972b3fd75db80260e9d4
