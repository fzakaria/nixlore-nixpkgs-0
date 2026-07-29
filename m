From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu: fix minimal build
Date: Wed, 29 Jul 2026 20:40:49 +0000
Message-ID: <547200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547200
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #547163

this PR fixes the build failure for minimal qemu by moving `libtasn1` into the minimal build inputs

the relevant test file from the build failure `tls-tests.c` [runs when qemu is compiled with `gnuutils`](https://github.com/qemu/qemu/blob/e1705a25aff35635c360bbaba4c2731d019a422a/tests/qtest/meson.build#L378). `tls-tests.c` defines [the helpers](https://github.com/qemu/qemu/blob/e1705a25aff35635c360bbaba4c2731d019a422a/tests/qtest/migration/tls-tests.c#L138) that show in the error within a `#ifdef CONFIG_TASN1` check, but there's [a test](https://github.com/qemu/qemu/blob/e1705a25aff35635c360bbaba4c2731d019a422a/tests/qtest/migration/tls-tests.c#L503) that calls the helper outwith any `CONFIG_TASN1` check, meaning if `gnuutils` is included but `libtasn1` isn't then the build fails.

this should probably also be fixed upstream but submitting changes to qemu is kind of a pain.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/547200
base-commit: 5fc144a88b0a521f7291fdc7bca519c09479ddb6
