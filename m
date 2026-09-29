From: "vimeh" <vimeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mermaid-cli: 11.17.0 -> 12.0.0
Date: Tue, 29 Sep 2026 21:05:45 +0000
Message-ID: <568384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568384
X-GitHub-Login: vimeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mermaid-js/mermaid-cli/releases/tag/12.0.0

Update the source and npm dependency hashes and add a Nixpkgs release note covering the changed defaults and CLI options. The existing Puppeteer dependency patch and Chromium wrapper remain unchanged. Nixpkgs' Node.js 24 satisfies the new Node.js >=22.13 requirement.

The migration note uses the shipped `--iconPacksNamesAndUrls` spelling, rather than the `--iconPacksAndUrls` name in the upstream release notes.

## Validation

- Sandboxed package build on x86_64-linux using `nix-update mermaid-cli --version 12.0.0 --format --build`.
- `nixpkgs-review wip --no-shell` passed on x86_64-linux.
- Installed `mmdc --version` reports `12.0.0`; `--help` works.
- Rendered a flowchart using the packaged Chromium: SVG with embedded fonts; classic-layout SVG with `--no-font-embed`; PNG with `--size 640`; fitted PDF; and Letter PDF with `--pdf-paper-format Letter`. Checked SVG content, PNG dimensions, and PDF page dimensions.
- `nixfmt --check`, `git diff --check`, and Nix LSP diagnostics passed.

Other platforms, icon loading, custom CSS, and the full upstream test suite were not tested.

AI assistance: Pi using OpenAI `gpt-6-astra` prepared the release note, ran validation, and drafted the commit message and PR description. Hashes were refreshed with `nix-update`; an independent AI review found no blockers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568384
base-commit: 708588c1742662a36a021ebeea20e2b9f4fec434
