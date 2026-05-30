From: "R0K0R" <R0K0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bintools-wrapper: add bare ld symlink for pseudo-cross builds
Date: Sat, 30 May 2026 20:15:57 +0000
Message-ID: <526112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526112
X-GitHub-Login: R0K0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `hostPlatform` and `buildPlatform` share the same config string but differ in `gcc.arch` (pseudo-cross), nixpkgs builds a prefixed `bintools-wrapper`. GCC's `collect2` identifies build==target by config string alone and calls bare `ld` — which doesn't exist in the wrapper, causing `collect2: fatal error: cannot find 'ld'`.

Adds bare `ld` -> `${targetPrefix}ld` symlink when `targetPrefix` is non-empty but config strings match.

**Before** (unpatched, pseudo-cross host with `gcc.arch = "meteorlake"`):
collect2: fatal error: cannot find 'ld'
compilation terminated.

**After** (`pkgs.musl` builds cleanly with `--override-input nixpkgs path:/patched-nixpkgs`):
/nix/store/ac8ilqn4nm8l03syh043ffwrh48v1z8i-musl-x86_64-unknown-linux-gnu-1.2.5

Assisted-by: Claude claude-sonnet-4-6 (Anthropic)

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/526112
base-commit: 6e5090a21dc6d2376014e40e2a4d8c91f9a76499
