From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Sat, 03 Jan 2026 01:13:45 +0000
Message-ID: <476455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #417177
Supersedes #428369

This splits the `tracy` package into three packages (`tracy_0_11`, `tracy_0_12`, `tracy_0_13`) which track the most recent upstream point releases of each. `tracy` is an alias to the most recent package, `tracy_0_13` (0.13.1).

The Tracy profiler guarantees neither forward nor backward compatibility between versions and selection of profiler version must match that of the project being profiled. This causes issues for developers supporting concurrent projects which require different versions of the tool.

This devendors dependencies which are compatible with those in nixpkgs. See the README for details on each dependency by tracy version.

This builds off of work by @MonaMayrhofer in #428369 and manages to avoid patches to `CPM.cmake` by arranging things in a very precise way determined via reading `CPM.cmake` and much trial-and-error.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Profiler GUI working on Linux and Apple Silicon.
  - [ ] Other binaries and actually profiling a target not yet tested.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Devendors dependencies where possible, see package README.md for details
- [X] Submitted fix for Darwin UI scaling issue upstream: https://github.com/wolfpld/tracy/pull/1259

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476455
base-commit: d08c08dfc60a8312e6cf1b992a6ab65f027ecd1d
