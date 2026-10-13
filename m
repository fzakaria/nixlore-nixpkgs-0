From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] sydbox: 3.51.2 -> 3.59.0
Date: Tue, 13 Oct 2026 17:18:56 +0000
Message-ID: <573693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573693
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR contains four distinct contributions:

1. The package update itself. [ChangeLog](https://gitlab.exherbo.org/sydbox/sydbox/-/blob/v3.59.0/ChangeLog.md)
2. I don't know since when, but `syd` also accept `--version`, so we can switch to `versionCheckHook` instead of the manually written tester.
3. At some point the upstream license was changed from GPL-3.0-or-later to GPL-3.0-only. This has been corrected in the metadata.
4. Finally I had Claude iterate on the skipped tests (regular build, static build, daemon-less Nix). Some skipped tests were removed in the meantime so their skips are unnecessary. There was also a big fat bug in the `checkFlags`, namely a missing `--skip=` prefix in the line `"proc::tests::test_proc_set_at_secure_test_32bit_static"` which then acted as a filter and *only* executed this test. Also the `"--exact"` flag was added so that things like `"--skip=sealbox::tests::test_secret_box_1"` match exactly, otherwise this would also match suffixes `_1`, `_10`, `_111`, etc.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573693
base-commit: 9a3300c4fc1b9e8d80bf1671db1d5eb37677d129
