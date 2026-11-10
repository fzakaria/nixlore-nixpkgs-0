From: "iamralch" <iamralch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nice-dcv-client: 2025.0.8846-1 -> 2026.0.14555-1
Date: Tue, 10 Nov 2026 05:24:13 +0000
Message-ID: <585922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585922
X-GitHub-Login: iamralch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `nice-dcv-client` from 2025.0.8846-1 to 2026.0.14555-1. Release notes: https://docs.aws.amazon.com/dcv/latest/adminguide/doc-history-release-notes.html

Beyond the version and hash, the 2026.0 viewer needed a few changes:

- bundled `libavcodec`/`libavutil` are now `.62`/`.60` (were `.61`/`.59`), so the `mv` list is updated
- `libsoup-3.0.so.0` is no longer shipped and nothing in the bundle needs it, so it is dropped
- `libadwaita` and `libproxy` are new inputs (autoPatchelf could not resolve them otherwise)
- `fix-paths.patch` applies unchanged

Test notes: built on x86_64-linux in an emulated x86_64 container with the Nix sandbox disabled, so I have not built it sandboxed. `dcvviewer --version` reports `2026.0 (r14555)` and `--help` runs. I did not open the GUI or connect to a server. `nixpkgs-review` was not run.

AI disclosure: this change and this description were prepared with Claude Code (claude-sonnet-5-5). I reviewed the change before submitting it, and the commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/` (`--version` and `--help` only; GUI and server connection not tested).
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585922
base-commit: 71ad73686529241ebd54c7aaba7b2662247f80aa
