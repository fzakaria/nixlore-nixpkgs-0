From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] linux-builder-vz: fix nixdb retention; harden registration against gc
Date: Fri, 28 Aug 2026 03:26:06 +0000
Message-ID: <557239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557239
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary goal of this PR is to fix the following VZ builder issue:

1. Registration file is gc'd because it doesn't register itself.
2. Builder reboots.
3. Since /nix/var is not persistent across reboots, database is lost.
4. Registration fails because its file is gone.
5. Still, machine boots because registration service is not blocking.
6. Later, another gc wipes everything else, including system closure.
7. Another reboot fails because init is gone.

This is not theoretical: I am drive-testing this builder for a few weeks and
I hit sudden builder inaccessibility due to this issue - where I couldn't ssh
into the builder, even after I reboot it. Disk image inspection revealed lots
of whiteouts on expected store paths.

---

The core changes are:
1. Persist complete `/nix` out of tmpfs, making store state survive reboot.
2. Load registration file from .ro-store that is whiteout-resistant.

The rest are just hardening adjustments for the registration service.

The branch also includes a new nixos test designed to catch regressions for
a configuration that resembles -vz builder (but using qemu), as well as a few
small refactoring patches to make it possible.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/557239
base-commit: fb204e42ecb4b4f579dbb14d65f23ad1b8ef4bb8
