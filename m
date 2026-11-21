From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cmake.setupHook: make parallel checking and installing follow parallel building
Date: Sat, 21 Nov 2026 19:12:10 +0000
Message-ID: <591426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591426
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cmake setup hook defaults `enableParallelBuilding` at build time, but its checking and installing defaults don't match `mkDerivation`'s:

1. Checking: `mkDerivation` sets `enableParallelChecking` only when the package sets `enableParallelBuilding` (#46079). It can't see the hook's build-time default, so `make check` runs without `-j` unless the package sets one of the two itself.

   This slows down check targets that compile tests. For example, gtsam 4.3.0 (#550188), whose `make check` compiles its tests, takes ~89 min to build on 16 cores without a workaround and ~16 min with one. The hook now enables parallel checking when building in parallel.
2. Installing: #217568 enabled parallel installs only for packages that build in parallel, but its default in this hook ignored `enableParallelBuilding = false`, so those packages still ran `make install -j`. Installing now follows `enableParallelBuilding`, for both the Make and Ninja generators.
3. `gnucash` and `easyrpg-player` set `enableParallelChecking = true`, which this makes redundant. This PR drops those lines.

## Testing

This rebuilds every CMake consumer, so I didn't run `nixpkgs-review`. Instead I rebuilt a few packages on x86_64-linux against cmake from `nixpkgs-unstable` [^1] (680275f0bb6a) with the old setup hook ("before") and with this PR's ("after").

| package | before | after |
| --- | --- | --- |
| gnucash, without `enableParallelChecking = true` | `make check` serial, 526 s | `make check -j6`, 249 s |
| easyrpg-player, without `enableParallelChecking = true` | `make check` serial, 223 s | `make check -j6`, 134 s |
| editorconfig-core-c (`enableParallelBuilding = false`) | `make install -j6` | `make install` serial |
| packcc (Ninja), with `enableParallelBuilding = false` added for this test | `ninja install -j6` | `ninja install -j1` |

Times are for the whole build. All of them built on both sides, and those with tests passed them.

[^1]: in the binary cache, and identical to this PR's base in the code touched here

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591426
base-commit: c772b52506678594d504a364344977b143e3ed49
