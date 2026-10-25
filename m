From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wasilibc: 32 -> 34, hello: fix build for WASI
Date: Sun, 25 Oct 2026 21:19:48 +0000
Message-ID: <578984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578984
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `wasilibc` from 32 to 34, and fix the build of `pkgsCross.wasi32.hello`.

Changelog: https://github.com/WebAssembly/wasi-sdk/releases/tag/wasi-sdk-34

With `wasilibc` 32, gnulib does not compile for WASI: `<stdio.h>` does not declare `flockfile` and `funlockfile`, and `<fcntl.h>` does not define `F_DUPFD`. `wasilibc` 34 fixes both. After that, the only gnulib problem is the `getdtablesize` replacement: it calls `getrlimit`, which WASI does not have. Hello does not call `getdtablesize`, thus `hello` sets the `configure` cache variables that skip the replacement on WASI. A gnulib fix for `getdtablesize` is in preparation.

`pkgsCross.wasi32.hello` builds and runs in `wasmtime`. The `hello` change applies only to WASI, thus it causes no rebuilds on other platforms.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578984
base-commit: 759957e52b1d3f2025ae00000fa2de95c10313bd
