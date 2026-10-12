From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub2: Replace passthru.tests.nixos-grub with attrset update
Date: Mon, 12 Oct 2026 18:20:04 +0000
Message-ID: <573302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573302
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/pkgs/README.md` documents that to run a package's tests, one should \~ `nix-build -A PACKAGE.passthru.tests`. `passthru.tests` is expected to be an attrset, and for "build it to run all tests" to work, any tests need to be top-level attributes within `passthru.tests`.

`grub2.passthru.tests.nixos-grub` is set to `nixosTests.grub`, which is an attrset of derivations, which means that simply building `grub2.passthru.tests` will not end up running any tests defined in `nixos-grub`.

Instead, take `nixosTests.grub`, prefix all the attrnames from it with "nixos-grub-", then update the "nixos-installer-" tests into it.

---

Tried to throw a fancy local script at the results of a `nixpkgs-review` of #567181 on my workstation (basically just "import `report.json` & `nixpkgs`, and run all the `passthru.tests` of every rebuilt package), and it died on `grub2.passthru.tests.nixos-grub` being a regular attrset instead of a derivation.

Before this PR, running `nix-build . -A grub2.passthru.tests` would only actually run the three installer tests:
```
/nix/store/sli1ihqphgiam8mbqwii740fvqzplk68-vm-test-run-installer-simpleUefiGrub
/nix/store/xrxzwjb6pzpp1sv9xgfha3jyjvy607b5-vm-test-run-installer-simpleUefiGrubSpecialisation
/nix/store/xs21qr0xhm8jhzx4sl89jnr9rdc8m3ii-vm-test-run-installer-simple
```
With this PR, all the tests from `nixosTests.grub2` also get run.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573302
base-commit: 3875da5786de799be65ea5b9c8c8f3d80400bed6
