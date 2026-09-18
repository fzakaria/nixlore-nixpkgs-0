From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] leaf-markdown-viewer: init at 1.28.3
Date: Fri, 18 Sep 2026 16:45:58 +0000
Message-ID: <564648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564648
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [leaf](https://github.com/RivoLink/leaf), a terminal Markdown previewer with a GUI-like experience: live watch mode, file picker, syntax highlighting, and TOC navigation.

The attribute is named `leaf-markdown-viewer` after the upstream crate name (`Cargo.toml` declares `name = "leaf-markdown-viewer"`); the binary it installs is `leaf`, exposed through `meta.mainProgram`.

- Upstream: https://github.com/RivoLink/leaf
- Homepage: https://leaf.rivolink.mg
- Changelog: https://github.com/RivoLink/leaf/blob/1.28.3/CHANGELOG.md

Notes:

- All five completions upstream ships in `completions/` are installed from the static files, so the binary is never executed at build time and cross-compilation is unaffected. Bash, fish, nushell, and zsh go through `installShellFiles`; `installShellFiles` has no PowerShell support and `pwsh` has no autoload directory, so `leaf.ps1` is installed by hand as `share/powershell/leaf.Completion.ps1`, following the convention used by `tea` and `openlist`.
- `reqwest` is declared with `default-features = false` and `rustls-tls`, so there is no `openssl` dependency.
- `dontUseCargoParallelTests = true` is needed: six tests in `src/tests/config.rs` mutate the same process-global `LEAF_TAB_TITLE_LENGTH` env var, so they race when cargo runs tests in parallel threads (reproducible on an 8-core Linux builder, passes by luck on Darwin). Serialising the test run keeps the full suite green rather than skipping the affected tests.
- `syntect` uses `regex-onig`; `onig_sys` builds vendored oniguruma with `cc` and does not need `rustPlatform.bindgenHook`.
- `src/clipboard.rs` and `src/editor.rs` shell out to `pbcopy`/`wl-copy`/`xclip`/`xsel`/`xdg-open`/`$EDITOR` at runtime, each behind a fallback (OSC 52 for clipboard). These are deliberately not wrapped into `PATH`, to avoid making optional features into hard closure dependencies.
- `leaf --update` downloads a release asset and overwrites its own binary, which cannot work from the read-only Nix store. It is patched out in `postPatch`, so it now exits with `leaf was installed through Nix; update it with your Nix configuration instead of ` + "`leaf --update`" + ` rather than failing with a permission error. `--replace-fail` is used so that a future version bump moving this code fails the build rather than silently restoring the self-updater.

### AI disclosure

Assisted by Claude Code (claude-opus-5). I reviewed and take full responsibility for all changes.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/564648
base-commit: c861d36b31c51262ca78f70d9e3da6f1130a63d4
