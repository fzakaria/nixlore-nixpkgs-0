From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixosTests.syncthing*: miscellaneous tidying
Date: Tue, 29 Sep 2026 12:45:04 +0000
Message-ID: <568245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR covers a variety of minor changes to the NixOS Syncthing tests, split into several commits for ease of reviewing and bisecting.

The most significant change is switching to using containers rather than VMs where possible, which means the tests now need to be built on a system with the [uid-range feature](https://nix.dev/manual/nix/2.35/command-ref/conf-file.html#conf-system-features), but without needing kvm and significantly faster.

Other changes in this PR:

- Use `lib` rather than `pkgs.lib`.
- When building VMs/containers, use `pkgs` from the guest Nixpkgs, not from the host that's running the test.
- Remove some pointless config from syncthing-no-settings, while also adding an extra check to avoid the test being able to pass by not having Syncthing running at all.
- Remove unused module arguments.
- Add myself as a maintainer for all these tests.
- **Late addition**: add missing Syncthing NixOS tests to `syncthing.passthru.tests`.
- **Late addition**: avoid use of `rec` per @tfc at <https://github.com/NixOS/nixpkgs/pull/568245#discussion_r4135415391>.

With significant thanks to @tfc for the excellent session at NixCon on best practices for NixOS tests.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran ~`nixpkgs-review`~ [npb](https://github.com/samestep/npb) on this PR.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568245
base-commit: 8b25d3076d5b89dbabfedd6075542988a2709146
