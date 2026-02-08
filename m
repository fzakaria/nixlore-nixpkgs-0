From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rumdl: optimize checkPhase, 0.1.14 -> 0.1.15
Date: Sun, 08 Feb 2026 13:55:54 +0000
Message-ID: <488341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488341
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Optimize checkPhase

This PR aims to stabilize Hydra results on Darwin. Running nixpkgs-review on GHA did not raise error for these platforms.
```console
> hydra-check rumdl --arch aarch64-darwin
Build Status for rumdl.aarch64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/rumdl.aarch64-darwin
✖ (Failed)     rumdl-0.1.14   2026-02-07  https://hydra.nixos.org/build/321115075
✔              rumdl-0.1.10   2026-02-02  https://hydra.nixos.org/build/320824558
✔              rumdl-0.1.8    2026-02-01  https://hydra.nixos.org/build/320802632
✔              rumdl-0.1.2    2026-01-29  https://hydra.nixos.org/build/320733063
✔              rumdl-0.1.1    2026-01-28  https://hydra.nixos.org/build/320486714

> hydra-check rumdl --arch x86_64-darwin
Build Status for rumdl.x86_64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/rumdl.x86_64-darwin
✖ (Timed out)  rumdl-0.1.14   2026-02-07  https://hydra.nixos.org/build/321115074
✔              rumdl-0.1.10   2026-02-02  https://hydra.nixos.org/build/320824555
✔              rumdl-0.1.8    2026-02-01  https://hydra.nixos.org/build/320802633
✔              rumdl-0.1.2    2026-01-29  https://hydra.nixos.org/build/320733062
✔              rumdl-0.1.1    2026-01-28  https://hydra.nixos.org/build/320486719

> hydra-check rumdl --arch aarch64-darwin --channel=nixpkgs-25.11-darwin
Build Status for rumdl.aarch64-darwin on jobset nixpkgs/nixpkgs-25.11-darwin
https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/rumdl.aarch64-darwin
✖ (Failed)  rumdl-0.1.10   2026-02-02  https://hydra.nixos.org/build/320822752
✖ (Failed)  rumdl-0.1.8    2026-02-01  https://hydra.nixos.org/build/320804586
✖ (Failed)  rumdl-0.1.2    2026-01-30  https://hydra.nixos.org/build/320739948
✔           rumdl-0.1.1    2026-01-28  https://hydra.nixos.org/build/320485736


> hydra-check rumdl --arch x86_64-darwin --channel=nixpkgs-25.11-darwin
Build Status for rumdl.x86_64-darwin on jobset nixpkgs/nixpkgs-25.11-darwin
https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/rumdl.x86_64-darwin
✖ (Failed)  rumdl-0.1.10   2026-02-02  https://hydra.nixos.org/build/320822753
✔           rumdl-0.1.8    2026-02-01  https://hydra.nixos.org/build/320804585
✔           rumdl-0.1.2    2026-01-29  https://hydra.nixos.org/build/320739947
✔           rumdl-0.1.1    2026-01-28  https://hydra.nixos.org/build/320485735
```
When I checked GHA, the total `nix-build` time was reduced to:

* aarch64-darwin: 21m -> 8m
* x86_64-darwin: 47m -> 15m

Follow-up: https://github.com/NixOS/nixpkgs/pull/484473

## Version up

Diff: https://github.com/rvben/rumdl/compare/v0.1.14...v0.1.15

Changelog: https://github.com/rvben/rumdl/blob/v0.1.15/CHANGELOG.md

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

cc: @Hasnep

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488341
base-commit: 755f7ec33ad6f6438742418774419ad04e49a8e1
