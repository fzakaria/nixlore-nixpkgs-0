From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shogihome: unpin electron version
Date: Wed, 21 Oct 2026 11:54:45 +0000
Message-ID: <576803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576803
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/576496.
Please let me unpin the electron version in this package for now.

Electron 43 is already used in upstream's development branch without any workarounds: https://github.com/sunfish-shogi/shogihome/commit/453b40e967dddbdc99910d5e17cc4fbd961bff2e#diff-7ae45ad102eab3b6d7e7896acd08c427a9b25b346470d7bc6507b6481575d519R95

I opened this PR without build checks because the electron is still building on Hydra and has not finished on my end.
```console
> hydra-check electron --channel nixpkgs-unstable
Build Status for electron.x86_64-linux on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/electron.x86_64-linux
✖ (Dependency failed)  electron-43.8.1   2026-10-21  https://hydra.nixos.org/build/350187748
✔                      electron-43.7.11  2026-10-19  https://hydra.nixos.org/build/349431091
✔                      electron-43.7.11  2026-10-15  https://hydra.nixos.org/build/349262943

> hydra-check electron_44 --channel nixpkgs-unstable
Build Status for electron_44.x86_64-linux on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/electron_44.x86_64-linux
✖ (Dependency failed)  electron-44.9.1  2026-10-21  https://hydra.nixos.org/build/350187791
✔                      electron-44.7.2  2026-10-19  https://hydra.nixos.org/build/349431141
✔                      electron-44.7.2  2026-10-15  https://hydra.nixos.org/build/349262968
```
However, cherry-picking this commit onto fe13242281a67641c0102cdb1087f0ebe586c7df(`https://releases.nixos.org/nixos/unstable/nixos-26.11pre1093333.fe13242281a6/nixexprs.tar.zst`) worked.
For both electron_43 and electron_44.

https://github.com/user-attachments/assets/8adc7c31-1b23-4657-abc7-bf3485fa1c72

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576803
base-commit: 0f706fb70bf69ed1ba5f4148d36a250303ee45c7
