From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python314Packages.python-lsp-black
Date: Mon, 20 Jul 2026 05:50:24 +0000
Message-ID: <543713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543713
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python-lsp-black` fails to build on the default Python 3.14 / setuptools 82 stack for two independent reasons:

- `tests/test_plugin.py` imports `pkg_resources`, which setuptools 81+ no longer ships → add `setuptools_80` to `nativeCheckInputs` (test-only).
- black 26.5 split `SourceASTParseError` out of `ASTSafetyError`; backport the upstream fix ([python-lsp-black#65](https://github.com/python-lsp/python-lsp-black/pull/65)).

This unblocks `spyder`.

Result of `nixpkgs-review wip` (x86_64-linux) — 4 built, 0 failed: `python313Packages.python-lsp-black`, `python314Packages.python-lsp-black`, `python313Packages.spyder`, `spyder`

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
Prepared with Claude Code (Claude Opus 4.8): failure diagnosis, patch, and this PR summary.
Reviewed, built, and verified by me before submission.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543713
base-commit: 0439769488144faee1d878234d36844c38591611
