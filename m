From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] venator: fix build; fix blank UI on NVIDIA GPU and X11
Date: Fri, 01 May 2026 18:08:28 +0000
Message-ID: <515556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515556
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix the build
  - Looks like this package never built on Hydra: https://hydra.nixos.org/job/nixpkgs/unstable/venator.x86_64-linux
  - This probably wasn’t caught because, once `cargoHash` was generated, `venator.cargoDeps.vendorStaging` would have needed to be rebuilt to catch the failure.
  - Moving `Cargo.lock` in `postPatch` is ineffective because `postPatch` is not passed to `fetchCargoVendor`. Removing `cargoRoot` is the simpler solution.
- Fix blank UI on NVIDIA GPU and X11
  - Caught while testing basic functionality of the binary
  - https://github.com/tauri-apps/tauri/issues/9394

ZHF: #516381

## Things done

- Built on platform:
  - [x] x86_64-linux — `venator{,.cargoDeps{,.vendorStaging}}`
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
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515556
base-commit: 05342ae77efddc27d5669e751829a8842ad9b9ff
