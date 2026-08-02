From: "alixander" <alixander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] d2, vimPlugins.d2-vim: move repositories to d2lang
Date: Sun, 02 Aug 2026 03:35:19 +0000
Message-ID: <548309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548309
X-GitHub-Login: alixander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the D2 and D2-Vim package sources to their canonical `d2lang` GitHub organization after the upstream repositories were transferred from `terrastruct`.

This updates the D2 fetch owner, current repository documentation/changelog links, and both the canonical Vim plugin source list and its generated derivation. It intentionally preserves the D2 version, source hash, vendor hash, Go import path, and metadata, as well as the D2-Vim version, revision, source hash, license, and attribution.

The old and new source archives for each pinned revision are byte-for-byte identical, so this is an ownership/link migration rather than a package update.

Validation:

- `git diff --check upstream/master...HEAD`
- Confirmed the new D2 contributing guide, v0.7.1 release page, D2-Vim repository, and D2 homepage return HTTP 200
- Compared old- and new-organization archives with `cmp`; both pairs are identical
  - D2 v0.7.1 archive SHA-256: `b784d6472d53fdaaa7ecc9bdbe23456e2b4a90e18736828028b3f951537e56a1`
  - D2-Vim `cb3eb7fcb1a2d45c4304bf2e91077d787b724a39` archive SHA-256: `78c8afd81d379062d223754da106a1146238591f3675d7cb22e17b89fefeac79`
- Local Nix evaluation, builds, and `nixpkgs-review` were not run because Nix is not installed on the test machine

Automation disclosure: this draft PR and its commits were prepared with OpenAI Codex (GPT-5). The commits include the required `Assisted-by:` trailers. The PR remains a draft pending the author's final human review.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/548309
base-commit: 5202f53b2e33bb8041a142796c5f10c62470d9dc
