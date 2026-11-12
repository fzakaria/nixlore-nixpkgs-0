From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cert-x-gen: 1.1.1 -> 1.8.0
Date: Thu, 12 Nov 2026 17:52:25 +0000
Message-ID: <587281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587281
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #584347

Hydra build: https://hydra.nixos.org/build/352355242

Cause: `cargoSetupHook` sets `LIBGIT2_NO_VENDOR=1` since #537108, but `libgit2-sys` 0.16 in 1.1.1 only accepts libgit2 1.7 while nixpkgs has 1.9, so the build script aborts.

Fix: Update to 1.8.0, which uses `libgit2-sys` 0.18 and builds against the system libgit2. The release also needs `aws-lc`. Shell templates are run through a hardcoded `/bin/bash`, which does not exist on NixOS, so it is pointed at the store bash. The full test suite passes with patched fixture shebangs, `python3`, `nodejs`, `procps`, CA certificates and an unset empty `RUST_LOG` (the build hooks export it empty, which disables the verbosity flags).

Tested: `nix-build -A cert-x-gen` on x86_64-linux (successful, including the full test suite)

AI disclosure: the fix and this description were drafted with Claude Code (claude-sonnet-5-5). I reviewed the diff and the test results myself.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587281
base-commit: c4c3c4129d84bbdb85f14365e19455e1eef873b4
