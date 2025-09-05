From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amass: 4.2.0 -> 5.0.1, fix build issues
Date: Fri, 05 Sep 2025 18:52:57 +0000
Message-ID: <440491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440491
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the `amass` package to a newer version and revises its build configuration to improve dependency management and simplify outputs. The most significant changes are the version upgrade, changes to build inputs, and removal of custom wordlist handling.

**Version and Dependency Updates:**

* Upgraded `amass` from version `4.2.0` to `5.0.1`, updating both the source and vendor hashes to match the new release.
* Added `pkg-config` to `nativeBuildInputs` and `libpostalWithData` to `buildInputs` to ensure proper compilation with required libraries without issues:
```bash
# amass binary
ERR   Error loading transliteration module, dir=(null)
   at libpostal_setup_datadir (libpostal.c:290) errno: No such file or directory
```
**Build and Output Simplification:**

* Removed the custom `wordlists` output and associated `postInstall` script that copied and compressed wordlist files; the package now only produces the default output because wordlists doesn't exists anymore.
* Deleted the documentation note about the location of wordlists in the package description.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/440491
base-commit: 006090512ba1a52b570815f96aeda2ae1f2005fc
