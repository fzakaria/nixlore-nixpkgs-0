From: "liviost" <liviost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tcia-data-retriever: init at 0.16.0-20260529
Date: Wed, 24 Jun 2026 15:49:44 +0000
Message-ID: <534985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534985
X-GitHub-Login: liviost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [TCIA Data Retriever](https://github.com/TCIA/data-retriever), a cross-platform desktop GUI (with a CLI mode in the same binary) for downloading medical imaging data from The Cancer Imaging Archive. It is a Wails v2 application (Go backend + Angular frontend), licensed Apache-2.0.

Notes:
- Packaged as a `by-name` package following the `tiny-rdm` Wails pattern (`buildGoModule` + `fetchNpmDeps` + `wails build -tags webkit2_41`).
- The Angular production build inlines Google Fonts over the network; disabled via a small `postPatch` setting `optimization.fonts = false` (fonts are already vendored in-tree), so the build works in the sandbox.
- Linux only, matching the other Wails packages in nixpkgs (`webkitgtk_4_1`).
- `meta.maintainers` is currently empty; happy to take a maintainer suggestion.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR (`nixpkgs-review rev HEAD`): 1 package added, `tcia-data-retriever` built successfully.
- [x] Tested basic functionality of `./result/bin/tcia-data-retriever` (CLI mode runs; binary links against webkitgtk via autoPatchelf).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## AI assistance disclosure

Per the [automation/AI policy], this contribution was assisted by **Claude Code using Claude Opus 4.8 (claude-opus-4-8)** (disclosed via the `Assisted-by:` commit trailer and here for the PR summary). The packaging, the three FOD hashes, and the build were reviewed and verified by the human submitter: hashes were independently recomputed with `nix hash path`, and the package builds cleanly under `nixpkgs-review`.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534985
base-commit: 9d57ad8f30da63b222699f18e6923747200f715b
