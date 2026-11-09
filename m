From: "gofroshka" <gofroshka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] goose-cli: fix build with system libraries
Date: Mon, 09 Nov 2026 00:35:38 +0000
Message-ID: <585196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585196
X-GitHub-Login: gofroshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fix `goose-cli` builds with the Rust setup hook's system-library policy by
adding `aws-lc`, `oniguruma`, `sqlite`, and `zstd` to `buildInputs` and the
package function arguments. These libraries correspond to the vendored
`aws-lc-sys`, `onig_sys`, `libsqlite3-sys`, and `zstd-sys` crates.

The system-library defaults were introduced by #537108
(`rustplatform.cargoSetupHook: force common system libs`). The package recipe
does not currently supply those dependencies.

The failure was reproduced on x86_64-linux at nixpkgs
`f4a03c008967841f2a0b3cb7c436fc6fc31671f6`:

```text
Can't probe for zstd in pkg-config:
No package 'libzstd' found
```

Keep the system-library policy enabled rather than setting
`dontCargoUseSystemLibs`. The Goose version, source hash, Cargo dependencies,
and existing test settings are unchanged. `goose-desktop` embeds `goose-cli`
and benefits from the dependency fix as well.

This is separate from the version update in #578652 and analogous to the
Codex system-library fix in #584667.

## Validation status

The patched CLI builds successfully in the x86_64-linux Nix sandbox, including
the existing `versionCheckHook`. Manual `goose --version` reports `1.55.0` and
`goose --help` exits successfully. `ldd` reports no missing libraries and shows
the binary linked to the nixpkgs copies of AWS-LC, Oniguruma, SQLite, and zstd.

The dependent `goose-desktop` package also builds successfully with the patched
CLI, and its existing `passthru.tests.smoke` passes. The smoke test emits a
non-fatal logging warning because its sandbox HOME is `/homeless-shelter`.
The desktop GUI has not been launched and no authenticated model session has
been tested.

Evaluation succeeds for x86_64-linux, aarch64-linux, and aarch64-darwin using
the pinned nixpkgs revision above. Only x86_64-linux builds were tested;
no build or runtime claims are made for the other platforms. `nixfmt` and
`git diff --check` pass.

## AI disclosure

The patch, investigation, local test commands, and this PR description were
prepared with OpenCode using OpenAI GPT-6.1 Sol. The submitter reviewed the
proposed dependency changes, local build/test results, and description before
submission.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests` (`goose-desktop.tests.smoke`).
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585196
base-commit: b5f6f64dbb19d9d89d040880ee904d52ecae0684
