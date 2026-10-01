From: "vimeh" <vimeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] herdr: 0.9.1 -> 0.9.3
Date: Thu, 01 Oct 2026 20:24:29 +0000
Message-ID: <569162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569162
X-GitHub-Login: vimeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Herdr from 0.9.1 to 0.9.3.

No Nixpkgs release-note entry: Herdr is new in 26.11 and was not present in 26.05.

Changelogs:
- https://github.com/herdrdev/herdr/releases/tag/v0.9.2
- https://github.com/herdrdev/herdr/releases/tag/v0.9.3

Retains the build fixes from https://github.com/NixOS/nixpkgs/pull/568618 (Linux) and https://github.com/NixOS/nixpkgs/pull/565882 (Darwin sandbox). The Zig dependency hash is unchanged.

Validation:
- Sandboxed `nix-build -A herdr` on x86_64-linux, including `versionCheckHook`.
- Built the same package derivation for aarch64-darwin on an Apple Silicon Mac over SSH, including `versionCheckHook`. Darwin used the host's existing `sandbox = false` setting; sandboxed Darwin building was not verified.
- CLI smoke tests passed on both x86_64-linux and aarch64-darwin: version, help, default configuration (parsed as TOML), skill output, and bash/fish/zsh completions compared with the installed files.
- Derivation evaluation on aarch64-linux; this platform was not built or runtime-tested.
- [`nixpkgs-review pr 569162 --tests`](https://github.com/NixOS/nixpkgs/pull/569162#issuecomment-5940278626) passed on x86_64-linux before the documentation-only removal of the release note: `herdr`, `nixpkgs-manual`, and `nixpkgs-manual.tests.manpage-urls` succeeded. The tool blacklisted `tests.nixos-functions.nixos-test`. The Herdr derivation is unchanged.
- `nixfmt --check` and `git diff --check` passed. Interactive TUI testing was not performed. Herdr's upstream tests remain disabled by the existing package definition; Herdr has no `passthru.tests`.

Automation disclosure: Pi (OpenAI gpt-6-astra) assisted with the package update, commit message, this PR description, and testing. Verification used Nix, nixpkgs-review, nixfmt, Git, and a Python standard-library CLI smoke test.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569162
base-commit: 8b63a6bafd1044f7f8b3f1802234f996c46a3436
