From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] mupdf, python3Packages.pymupdf: update to 1.28.x
Date: Mon, 12 Oct 2026 19:31:17 +0000
Message-ID: <573327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573327
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### mupdf 1.28.5

Commits: https://github.com/ArtifexSoftware/mupdf/compare/1.27.2...1.28.5

Changelog: https://github.com/ArtifexSoftware/mupdf/blob/1.28.5/CHANGES

1. Updated Makefile patch to support changes between 1.28.4 and 1.28.5.
2. `mupdf` un-bundled `pipcl`; added `pipcl` to native build inputs for Python builds
3. `mupdf` now constructs a virtual environment and calls `pip install --upgrade` to populate it. (`autovenv.py`) Added a patch to disable calls to `autovenv` and `pip`.
4. Added a python-with-packages to configure an interpreter for wrapper scripts. (Else they would use `autovenv`.)

### python3Packages.pymupdf 1.28.2 + CVE patch

Commits: https://github.com/pymupdf/PyMuPDF/compare/1.27.2.3...1.28.2

Changelog: https://github.com/pymupdf/PyMuPDF/blob/1.28.2/changes.txt

1. Version update
2. [CVE-2026-82035](https://nvd.nist.gov/vuln/detail/CVE-2026-82035) documents a path escape error in releases up to current. A post-release commit fixes this, applied as a patch.

Fixes #563476
Supersedes #539022

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573327
base-commit: baa82799b627d760265eae9965b54c180462de23
