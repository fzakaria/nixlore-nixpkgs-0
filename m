From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/48] nixos/profiles/minimal/bootable: init
Date: Tue, 07 Apr 2026 21:43:12 +0000
Message-ID: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a minimal module profile for lib.nixos.evalModules that produces a bootable NixOS system with 53 modules (and adds a test for that).

A bit more invasive, but also more thorough take on https://github.com/NixOS/nixpkgs/pull/401751 et al in a way. We can reduce the resulting module set even further, but I'd prefer to do so iteratively in follow-up PRs. I also have a [minimal container profile ](https://github.com/phaer/nixpkgs/commit/8b4e20632da2da49bc33fbc992e5cb84417ea72e) planned.

---

`lib.nixos.evalModules` (with `featureFlags.minimalModules`) is the experimental entrypoint for evaluating NixOS with an explicit module set - empty even by default - instead of all >1500 modules from `module-list.nix`. This significantly speeds up evaluation for minimal nixos closures (~25% for the booteable profile) and eases future developments around leaner NixOS closures.

Currently, many modules have hard cross-module dependencies: they read `config.services.foo.enable` or set `services.bar.baz` for modules that may not be loaded. With a custom module set this causes evaluation errors.

We make many of those cross-module dependencies optional and add a new minimal/bootable.nix profile, as well as a test for it, to ensure we'll notice future breakage.

---

## Status & dependencies

This PR is ready, it just currently includes its pre-requisites for convenience during review. Only the last commit is intended to be merged here. I'll rebase once each of the following PRs is merged:

- [x] https://github.com/NixOS/nixpkgs/pull/507667
- [ ] https://github.com/NixOS/nixpkgs/pull/507676
- [ ] https://github.com/NixOS/nixpkgs/pull/507695
- [ ] https://github.com/NixOS/nixpkgs/pull/507727

---

## Stats (master + module-list.nix vs this branch + minimal/bootable.nix)

 | Metric              | upstream master full | patched minimal | Ratio          |
   | ------------------- | -------------------: | --------------: | -------------: |
   | CPU time            |               2.99 s |          1.76 s |           1.7× |
   | Values              |           11,946,710 |       7,866,649 |           1.5× |
   | Attr sets           |            1,743,825 |       1,046,435 |           1.7× |
   | Thunks              |            8,182,353 |       4,996,561 |           1.6× |
   | Expressions         |            1,493,514 |         302,636 |           4.9× |
   | Primop calls        |            2,759,295 |       1,622,118 |           1.7× |
   | GC total            |               610 MB |          419 MB |           1.5× |
   | Wall-clock (5 runs) |      3.006 s ± 0.018 | 1.976 s ± 0.018 | **1.52× ± 0.02** |

---

## Prior Work & Discussion

* https://github.com/NixOS/nixpkgs/pull/401751
* https://github.com/NixOS/nixpkgs/pull/148456
* https://github.com/NixOS/rfcs/pull/22

---
GitHub: https://github.com/NixOS/nixpkgs/pull/507740
base-commit: 9dafbb93322c8d112c1675d71edfe03cff231f61
