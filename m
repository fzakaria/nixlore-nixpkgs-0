From: "ruiiiijiiiiang" <ruiiiijiiiiang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flashrom: fix dangling test chip lifetime
Date: Mon, 14 Sep 2026 20:54:33 +0000
Message-ID: <563332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563332
X-GitHub-Login: ruiiiijiiiiang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes

Fixes a dangling pointer in flashrom's bad-chip unit test. The setup_bad_chip() helper passed the address of a stack-local mock_chip to setup_chip(), which retained the pointer after the helper returned. On AArch64 this caused the test to observe corrupted chip metadata and fail. Keep the mock chip alive for the test by giving it static storage duration. This is temporary until flashrom includes an upstream correction.

Credits to [ys319](https://github.com/ys319/dotfiles/commit/66bd3dda37be12cb40706e899fccd99083e2e343)

Fixes NixOS/nixpkgs#558302

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Flashrom's Meson test suite passed: 2/2 tests.

Test command:

```console
nix build .#nixosConfigurations.pi.config.system.build.toplevel \
  --override-input nixpkgs path:/home/rui/Projects/nixpkgs \
  --no-write-lock-file --no-link --print-build-logs \
  --max-jobs 1 --cores 1
```

The full Pi system derivation passed, including flashrom's two test suites.

This PR was prepared with assistance from Codex (GPT-5).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/563332
base-commit: 772b0c50fc7f85d7254982b67fa7975fb424fef7
