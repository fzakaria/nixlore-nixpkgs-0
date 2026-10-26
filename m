From: "ajbarryiii" <ajbarryiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] localflow: init at 0.1.0
Date: Mon, 26 Oct 2026 04:28:06 +0000
Message-ID: <579077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579077
X-GitHub-Login: ajbarryiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [LocalFlow](https://github.com/ajbarryiii/LocalFlow), a local push-to-talk dictation daemon for Wayland and X11 desktops. You hold a key, speak, and release, and the text is typed into the focused window. Speech recognition runs on the CPU, and nothing leaves the machine. This packages the Linux release `linux-v0.1.0` (the Rust workspace in `linux/`), and adds me as a maintainer in a separate first commit.

Notes:
- **`x86_64-linux` only.** The speech-recognition kernels are AVX-512 and AVX2 only. On other platforms the package builds, but the daemon cannot load a model.
- **The speech model is not packaged.** The CC-BY-4.0 exports are a few hundred MB. Users run `localflowctl fetch-model` once, which downloads pinned Hugging Face revisions with curl, checks every file's SHA-256, and installs them under `~/.local/share/localflow/model`. `localflowctl` is wrapped to have curl on its PATH.
- **Installed alongside the binaries:** a systemd user unit (ExecStart points at the store path), the desktop file the desktop portal's global shortcuts need, and the compositor key bind examples under `share/doc/localflow/examples`.
- **Tests run in `checkPhase`** (567 tests). The integration tests that need a private D-Bus session, a headless compositor or PipeWire are skipped through the upstream `LF_SKIP_*` variables. One wall-clock timing test is skipped with `checkFlags`. `versionCheckHook` checks `localflowd --version`.

Validation:
- `nix-build -A localflow`: build and check pass, and `versionCheckHook` finds 0.1.0.
- `./result/bin/localflowd --version`, `localflowd --help`, `localflowctl --version`, and `localflowctl status` against a running daemon.
- `nixfmt --check pkgs/by-name/lo/localflow/package.nix`.
- `nix-build lib/tests/maintainers.nix` for the maintainer entry.
- `nixpkgs-review pr 579077` at ddb152f, using the GitHub evaluation: 1 package built (`localflow`) on x86_64-linux, no failures.

AI disclosure: the package, both commits and this description were prepared with Claude Code (Claude Opus 5.5) and reviewed by Codex (gpt-6.1-sol). I review it before marking the PR ready.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/579077
base-commit: d4a742eb5a9ef214913f5a90a8ed1ce48d86e668
