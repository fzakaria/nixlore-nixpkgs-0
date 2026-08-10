From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: replace `map (x: x.attr)` with `catAttrs`
Date: Mon, 10 Aug 2026 13:52:26 +0000
Message-ID: <551152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551152
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Find replace `map (x: x.y)` with `catAttrs "y"` throughout `lib`.

Leads to less lookups and less intermediate values

  `NIX_SHOW_STATS=1 nix eval --expr 'map (x: x.a) (builtins.genList (i: { a = i; }) 999)'`
```json
{
  "cpuTime": 0.010325999930500984,
  "envs": {
    "bytes": 33000,
    "elements": 2126,
    "number": 1999
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 160336
  },
  "list": {
    "bytes": 15984,
    "concats": 0,
    "elements": 1998
  },
  "nrAvoided": 1000,
  "nrExprs": 60,
  "nrFunctionCalls": 1998,
  "nrLookups": 1000,
  "nrOpUpdateValuesCopied": 0,
  "nrOpUpdates": 0,
  "nrPrimOpCalls": 2,
  "nrThunks": 3,
  "sets": {
    "bytes": 42032,
    "elements": 1127,
    "number": 1000
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 24,
    "Env": 8,
    "Value": 16
  },
  "symbols": {
    "bytes": 2461,
    "number": 263
  },
  "time": {
    "cpu": 0.010325999930500984,
    "gc": 0.0,
    "gcFraction": 0.0
  },
  "values": {
    "bytes": 49920,
    "number": 3120
  }
}

```
  `NIX_SHOW_STATS=1 nix eval --expr 'builtins.catAttrs "a" (builtins.genList (i: { a = i; }) 999)'`
```json
{
  "cpuTime": 0.009538000449538231,
  "envs": {
    "bytes": 17016,
    "elements": 1127,
    "number": 1000
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 135568
  },
  "list": {
    "bytes": 15984,
    "concats": 0,
    "elements": 1998
  },
  "nrAvoided": 1001,
  "nrExprs": 59,
  "nrFunctionCalls": 999,
  "nrLookups": 2,
  "nrOpUpdateValuesCopied": 0,
  "nrOpUpdates": 0,
  "nrPrimOpCalls": 2,
  "nrThunks": 2,
  "sets": {
    "bytes": 42032,
    "elements": 1127,
    "number": 1000
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 24,
    "Env": 8,
    "Value": 16
  },
  "symbols": {
    "bytes": 2461,
    "number": 263
  },
  "time": {
    "cpu": 0.009538000449538231,
    "gc": 0.0,
    "gcFraction": 0.0
  },
  "values": {
    "bytes": 33920,
    "number": 2120
  }
}
```
Made an exception to use `getValues` in the merge option in `lib.types`, since I saw that was used somewhere above as well. Seems semantically more correct.

`nix-instantiate --eval --strict lib/tests/misc.nix` passes fine, and evaling a random NixOS config `nix eval .#legacyPackages.x86_64-linux.nixosTests._3proxy.nodes.peer0.config.system.build.toplevel` looks fine as well.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [X] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/551152
base-commit: 2c9b1f085e5627223bf87375edbeac681e8cfb44
