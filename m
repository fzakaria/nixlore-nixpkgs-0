From: "aki05162525" <aki05162525@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mise: 2026.10.3 -> 2026.10.17
Date: Thu, 22 Oct 2026 07:54:32 +0000
Message-ID: <577218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577218
X-GitHub-Login: aki05162525
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release: https://github.com/jdx/mise/releases/tag/v2026.10.17
Changelog: https://github.com/jdx/mise/blob/v2026.10.17/CHANGELOG.md

This release stops trusting the eight compromised eMudhra intermediate CA certificates in mise's embedded npm backend, by bumping `webpki-root-certs` to 1.0.10 and `rustls-webpki` to 0.103.16 (jdx/mise#14781). The vendored `Cargo.lock` of v2026.10.17 contains both versions.

Supersedes #574454, which has a failing `nixpkgs-review` result. It also includes the changes of the unpublished 2026.10.16 tag; the only behavior change called out under "Upgrading" is that a relative `find_up` in `env._.file` now starts at the config root.

Newly skipped tests (Linux only; macOS has `/bin/sleep` and `/bin/bash`):

- `toolset::running::tests::finds_a_process_by_its_executable`
- `toolset::running::tests::finds_a_process_through_a_symlinked_install_path`
- `toolset::running::tests::matches_whole_path_components`

  These copy `sleep` from `/usr/bin` or `/bin`, which the sandbox does not provide, and panic with `sleep binary`.

- `file::tests::links::un_dmg_detaches_image_left_attached_by_interrupted_run`

  The fake `hdiutil` the test writes starts with `#!/bin/bash`, so running it fails with ENOENT. Same cause as the two `un_dmg_*` tests already skipped on Linux.

With these skips the suite reports 4354 passed, 0 failed, 10 skipped on x86_64-linux.

On Darwin, `darwin.ps` is added to `nativeCheckInputs`: `toolset::running::tests::lists_every_process_on_macos` (new in jdx/mise#14020) runs `ps` from `PATH`, which the build environment doesn't provide, and panicked with `NotFound` in the first nixpkgs-review run.

This PR description and the commit were prepared with Claude Code (Claude Opus 5.5) and reviewed by me; the commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

`nixpkgs-review rev HEAD` (x86_64-linux): ✅ 1 package built: `mise`

`./result/bin/mise --version`: `2026.10.17 linux-x64`

`nix-build -A mise --option sandbox false` (aarch64-darwin): ✅ 4360 passed, 21 skipped

cc maintainers: @konradmalik @Br1ght0ne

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577218
base-commit: 0b418f6629d0852241a0634e32a508f14d6fb929
