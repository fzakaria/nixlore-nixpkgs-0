From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.filesystem.listFilesRecursiveCond: init
Date: Sun, 18 Jan 2026 18:11:01 +0000
Message-ID: <481379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481379
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's several community functions/libraries for "automatic" imports (like [import-tree](https://github.com/vic/import-tree)). However, I've found that these end up unnecessarily wrapping `lib.fileset`, and generally being unoptimized. We can account for most usecases with a simple `condition` function that's called on every regular file found.

The entire logic only requires three builtins (readDir, concatMap, and attrNames). I use a trick I learned from @adisbladis, where rather than using `mapAttrsToList`, which maps each attribute to a new value, then takes that value, we instead map over the _names_, access the old value with `attrset.${name}`, and return the new value. This prevents us from needing to allocate duplicate attribute names, that we end up ignoring with `attrValues` anyways. We also use `concatMap` while recursing, rather than running a `flatten` at the very end.

In a future PR, I'd like to land some of these performance improvements to the normal `listFilesRecursive`, and compare that to [this version](https://github.com/NixOS/nixpkgs/pull/449744#issuecomment-3383857304) by philip to see what's faster.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481379
base-commit: 4107b1296f8c53510bf6a0dacb52ef0ecdb56368
