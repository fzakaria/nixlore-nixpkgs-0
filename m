From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autosuspend: add missing test dependencies
Date: Tue, 03 Nov 2026 01:04:48 +0000
Message-ID: <582499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582499
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add `sphinx` and `docutils` to `nativeCheckInputs`.

`tests/test_ext_autosuspend.py` imports `doc/ext_autosuspend.py`, which requires both packages directly. They were previously only available transitively through the optional docs dependencies, so `withDocs = false; withMan = false;` failed during test collection:

```
E   ModuleNotFoundError: No module named 'docutils'
```

## Verification

Before this change, on current `master`, the override below fails at test collection with the error above. After this change, all of these builds succeed:

```bash
nix build --no-link --impure --expr '(import ./. { }).autosuspend'
nix build --no-link --impure --expr '(import ./. { }).autosuspend.override { withDocs = false; withMan = false; }'
nix build --no-link --impure --expr '(import ./. { }).autosuspend.override { withDocs = false; }'
nix build --no-link --impure --expr '(import ./. { }).autosuspend.override { withMan = false; }'
```

The test suite reports `380 passed, 2 skipped, 19 deselected` in each case. The `nixosTests.autosuspend` VM test also passes.

> **AI disclosure:** DeepSeek Harness (deepseek-flash) and Claude Agent SDK (claude-opus-5-5) were used to analyze the package and draft this change. I reviewed the resulting patch, ran the builds and tests listed below, and is responsible for this contribution.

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
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582499
base-commit: 3f6248ea2722de5d618bee6db1bda075e77a57bf
