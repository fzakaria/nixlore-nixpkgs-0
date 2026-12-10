From: "duhubz" <duhubz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zzt-rust: init at 1.0.2
Date: Thu, 10 Dec 2026 13:57:51 +0000
Message-ID: <600356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600356
X-GitHub-Login: duhubz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `zzt-rust` 1.0.2, a modern cross-platform Rust port of Tim Sweeney's 1991 DOS game ZZT 3.2 featuring a native EGA graphical window, classic 80x25 terminal UI (`--tui`), ZZT-OOP interpreter, and built-in world editor.

Supersedes #600096 (which could not be reopened after a branch history fix), addressing all feedback from @keenanweaver:
- Updated to latest upstream release `v1.0.2`
- Rebased on latest `master` and squashed cleanly to 2 commits (`maintainers: add duhubz` + `zzt-rust: init at 1.0.2`), both with `Assisted-by:` trailers
- Added a fallback launcher so bare `nix run` opens the bundled `DEMO.ZZT` instead of a blank board while preserving `zzt.cfg` / `TOWN.ZZT` precedence when present
- Added `rustPlatform.bindgenHook` on Darwin (already verified building on `aarch64-darwin` in #600096) and `passthru.updateScript = nix-update-script { };`

- Homepage: https://github.com/duhubz/zzt-rust
- License: MIT (bundles only the MIT-licensed *Reconstruction of ZZT* `DEMO.ZZT`, `ZZT.DAT`, and `*.HLP` resources; Epic MegaGames shareware `TOWN.ZZT` is excluded)
- **AI/automation disclosure:** This packaging expression and PR were prepared with AI coding-agent assistance (OpenCode / Google Gemini 4 Neon) under the direction of the upstream maintainer (`@duhubz`), built and verified cleanly with `nix-build` and `nixfmt --check` on `x86_64-linux`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600356
base-commit: b0757b4d30afc1c164d29125fda47f397d8ee425
