From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libjpeg-turbo: fix mingw-boolean.patch preprocessor balance
Date: Fri, 02 Jan 2026 16:12:43 +0000
Message-ID: <476269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476269
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix an unbalanced preprocessor block in `mingw-boolean.patch` that breaks MinGW cross-compilation builds.

## Changes

The patch `pkgs/by-name/li/libjpeg_turbo/mingw-boolean.patch` was missing a closing `#endif`, causing preprocessor block imbalance errors during MinGW builds. This led to cascading type errors that obscured the real issue.

This PR:
- Adds the missing `#endif` to close the `HAVE_BOOLEAN` conditional block
- Corrects the diff hunk header to match the actual patch content

## Validation

### Cross build (MinGW)
`nix build .#pkgsCross.mingwW64.libjpeg_turbo --no-link -L`

### Native build (regression check)
`nix build .#libjpeg_turbo --no-link -L`

## Things done

- Built on platform:
  - [x] x86_64-linux (cross to mingwW64)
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
[lib/tests]: https://github.com/NixOS/nixpkgs/blob

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476269
base-commit: c1011b2e3cf126278729c8923ae4b6ced9571e61
