From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] whatcable: check installed app and bundled CLI
Date: Fri, 16 Oct 2026 22:32:54 +0000
Message-ID: <575017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575017
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add installation checks for the WhatCable app and its bundled CLI while retaining the existing bundle-version check.

The checks validate the executable declared by `CFBundleExecutable`, the bundled helper, and the `$out/bin/whatcable` symlink target. CLI smoke tests check exact `--version` output and successful `--help` output. Both modes return before hardware probing or GUI launch; cable discovery and hardware-dependent JSON output are not tested.

The CLI is copied to a temporary directory together with its plist and Swift resource bundles for execution. Running it directly from the output app caused macOS to attach protected `com.apple.macl` metadata and prevented Nix from finalizing that output. The disposable layout avoids that issue while testing the installed helper bytes and resources.

Depends on #573607 (WhatCable 1.5.0), based on its exact head `4a124e82e280fcf20f78379c176ab9550ab6ee8b`. Until that update merges, the diff also includes its version bump.

### Validation

- aarch64-darwin package build and installation checks pass locally (daemon sandbox disabled).
- Eight disposable override builds fail for missing app executable, missing CLI, removed CLI executable permissions, wrong CLI version, wrong symlink target, missing Swift resources, a version command that prints the expected version but exits with an error, and invalid help output.
- Installed app contents are byte-identical to the baseline. Separate Apple signature verification passes, including the helper and widget; signature verification is not part of the build.
- nixfmt, git diff --check, and nixpkgs-vet pass.
- [Hosted nixpkgs-review passed with sandbox=true](https://github.com/TyceHerrman/nixpkgs-review-gha/actions/runs/38976974259) on the identical pre-squash tree (`5b3a96f1bc34c1a1aa2352a1863e1fab014942a0`); the build and installation checks passed. The squash changes commit history only. No GUI or connected-device functionality is claimed.

Implementation and PR text assisted by Codex (GPT-6). Draft for human review.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575017
base-commit: 283bfb6f5ad18b1ca13524b88c74a4b581027d23
