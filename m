From: "DavidFair" <DavidFair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qemu_ga: init -> Alias to qemu:ga, dropping ~1700 requisites for QEMU guest agent
Date: Tue, 17 Feb 2026 19:55:26 +0000
Message-ID: <491484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491484
X-GitHub-Login: DavidFair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduces the number of dependencies for any user of `services.qemuGuest` by ~1715 requisites, including x265, SDL, ...etc. on headless systems.

More details (including how that number was calculated) can be found in each commit. Top level summary:

- Add a `pkg.qemu_ga` target that builds the QEMU guest agent only as a minimal qemu build.- This makes it easier to reason with, apply overlays, or investigate the potential attack surface of this package.
- Update the `services.qemuGuest` module to point to the new dedicated pkg
- Added a release note that `services.qemuGuest` will no longer build documentation. That means anyone who uses `services.qemuGuest` will need to manually re-enable documentation afterwards or use the full `qemu_kvm` package like before.

## Things done

- Validated the new `qemu_ga` target builds
- Switched a Linux x86-64 qemu-kvm machine between the two module definitions, which happened without interruption
- Rebooted the VM to validate QEMU continues reporting, which it did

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
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

(Tried to, but first PR to this repo, so let me know if I've missed anything)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/491484
base-commit: da71bcb5c268c1f8ca8c3ea704b04f0782469298
