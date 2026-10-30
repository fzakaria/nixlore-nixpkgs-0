From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hashcat: 7.1.2 -> 8.0.0
Date: Fri, 30 Oct 2026 20:04:02 +0000
Message-ID: <581113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581113
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Upgrade hashcat to [the latest release, 8.0.0](https://github.com/hashcat/hashcat/releases/tag/v8.0.0).

> If you have an hour, here's the writeup: [Full Release Notes and detailed writeup](https://github.com/hashcat/hashcat/blob/v8.0.0/docs/releases_notes_v8.0.0.pdf)
> Here's a quick summary:

>    11 major features and four new attack-modes
    146 new hash-modes and 306 bug fixes
    4,091 files changed, with 439,469 lines added and 229,313 deleted
    Contributions from 63 people, 43 of them first-time contributors

Also update and clean up the `LD_LIBRARY_PATH`-sections using `appendRunpaths`.

Solves #580814. Implements some build changes, such as https://github.com/hashcat/hashcat/blob/v8.0.0/docs/changes.txt#L414-L415, and cleans up the dynamic library patching for both Linux and darwin.

---

As hashcat can behave differently across different platforms and GPU types, we need to test it in various setups;

- [x] NixOS with AMD graphics and ROCm
  - `nix build .#pkgsRocm.hashcat` or `nix build --expr 'with (import ./. { config.rocmSupport = true; }); hashcat' --impure -L`
  - `./result/bin/hashcat -m 100 --benchmark`
  - Tested working with integrated and discrete AMD graphics, NixOS on x86_64
  - HIP API (default used) and OpenCL (default skipped)
- [ ] NixOS with Nvidia graphics and CUDA
- [ ] NixOS with Intel graphics
- [x] Apple Silicon
   - `nix build .#hashcat`
   - `./result/bin/hashcat -m 100 --benchmark`
   - Tested working on aarch64-darwin, MacOS Tahoe 26.6.2 on M2 Max
   - Metal (default skipped) and OpenCL (default used)
- [ ] Other platforms?

---

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
    - [x] Tested the main `hashcat` binary
    - [ ] Some helper scripts remaining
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `a914e2db4cd8f8e084bc1fa613c4a579ec9583df`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hashcat
- wifite2

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- hashcat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581113
base-commit: aaa1f248d2772e6a792e88b4453d5521c43bd2a9
