From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/test-driver: add option to force kvm use
Date: Mon, 13 Apr 2026 12:35:25 +0000
Message-ID: <509553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509553
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the test driver can not access kvm(linux)/hvf(macos), it falls back to launching the VMs via tcg which is much slower. This is indicated via this log message:
```
vm-test-run-simple> qemu-system-x86_64: Could not access KVM kernel module: Permission denied
vm-test-run-simple> qemu-system-x86_64: failed to initialize kvm: Permission denied
vm-test-run-simple> qemu-system-x86_64: falling back to tcg
```
Since this log message is buried in the huge log output of the test driver, it is often is missed by users causing them to wonder why the test driver is so slow.

This PR introduces a new option `qemu.forceAccel = true;` which will make a test fail if the respective acceleration backend is not available. An error message that makes users aware of the problem is printed:
```
vm-test-run-simple> forceAccel is enabled but /dev/kvm is not accessible (permission denied).
vm-test-run-simple> Check that your user is in the 'kvm' group or that /dev/kvm has the correct permissions.
```
Also cherry picked https://github.com/NixOS/nixpkgs/pull/509654 since it was merged into staging instead of staging-nixos.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/509553
base-commit: ae012bdd40f809b86b732820708d4d83f1f16940
