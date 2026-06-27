From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] blesh: update and patch build helper shebangs
Date: Sat, 27 Jun 2026 10:00:35 +0000
Message-ID: <535972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535972
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #535733.

Update `blesh` to the latest upstream snapshot. This includes upstream's fix for the source-build regression reported in #535733: in sandboxed Linux builds, the generated decode hashes became empty because `mwg_pp.awk` executed `./make_command.sh hash ...`, but `make_command.sh` used `#!/usr/bin/env bash`, and `/usr/bin/env` is not available in the Nix Linux sandbox.

The updated upstream now calls `bash ./make_command.sh` from the `mwg_pp.awk` expansion, so patching `make_command.sh` is no longer strictly required for that specific call path. However, the build helper still has a shebang that does not work in the Linux sandbox, and there are similar build-time helper shebangs under `make/`. Patch them in Nixpkgs as build-time shebangs so the checked-out source tree is valid in the sandboxed build environment.

This also drops `skip-readonly-runtime-dir.patch`, which is no longer needed after the upstream runtime-dir fallback change.

Verified on x86_64-linux, aarch64-linux, and aarch64-darwin. On Linux, I built with sandboxing enabled and confirmed that the generated decode hashes are non-empty and keyboard input works after `ble-attach`.

## AI disclosure

Codex CLI with gpt-5.5 default (OpenAI) helped investigate this issue across NixOS/hydra, akinomyoga/ble.sh, Nixpkgs, and the diff between the upstream nightly tarball and the Nixpkgs source-build output. Based on that investigation, Codex helped identify the interaction between the Linux sandboxed build environment and the ble.sh source build, and suggested patching the build-time shebangs. I reviewed the resulting diff in full and manually verified through local builds and runtime testing that the change fixes the issue.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/535972
base-commit: 4f2f60c1f93cc4765fdee9a938ee97e61fc24202
