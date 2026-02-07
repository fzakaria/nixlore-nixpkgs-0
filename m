From: "ItsAzM8" <ItsAzM8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Fixed nv-fabricmanager Build Phases
Date: Sat, 07 Feb 2026 06:25:16 +0000
Message-ID: <487858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue when trying to move over to NixOS 25.11 from 25.05 while using [hardware.nvidia.datacenter.enable](https://search.nixos.org/options?channel=unstable&query=datacenter).

Seems that something going on in one of  the build phases is causing the following to happen when the `nv-fabricmanager` binary is called: [nv-fabricmanager.log](https://github.com/user-attachments/files/25142867/nv-fabricmanager.log).

The exact same output is logged when running checking the nv-fabricmanager binary with ldd. There is a part of the installPhase that checks the binaries with ldd, but it just checks `grep -vqz "not found"`, which doesn't appear in the above. This means the derivation still gets evaluated successfully, but the built binary is in a broken state.

## Things done

* Revert build phases back to how they were in NixOS 25.05.
* Enabled the `installCheckPhase`. This solves the issue without change as it runs the binary and checks to see if the version gets logged.
* Enabled the checkPhase and pulled the ldd check from the installPhase into the checkPhase. Makes more sense to be in the checkPhase imo.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/487858
base-commit: d2e399658d0086ba0b786905d0f5fc1702a7a13c
