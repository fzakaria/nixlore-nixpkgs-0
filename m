From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] various: migrate from rev to tag
Date: Thu, 09 Apr 2026 16:40:00 +0000
Message-ID: <508358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508358
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the way GitHub sources are fetched in multiple package definitions. The main change is to consistently use the `tag` and `hash` attributes instead of `rev` and `sha256`, aligning with recent Nixpkgs conventions. Additionally, some attribute names are updated for clarity and correctness, and a minor fix is made to a changelog URL.

**Standardization of fetch attributes:**

* Replaced `rev` with `tag` and `sha256` with `hash` in all `fetchFromGitHub` expressions across many package files (e.g., `package.nix` files for `3proxy`, `6tunnel`, `9pfs`, `abi-compliance-checker`, `adapta-backgrounds`, `adapta-gtk-theme`, `blis`, `clipster`, `cloudlog`, `crawl`, `cryfs`, `cups-filters`, `db-rest`, `denaro`, etc.).

* Updated the `hash` values to use the new format where necessary, ensuring correct hash values with the new attribute.

**Consistency improvements:**

* Changed all instances of `rev = version;` to `tag = version;` for consistency and clarity.

**Other minor fixes:**

* Fixed a changelog URL in the `aircrack-ng` package to use the correct attribute (`tag` instead of `rev`).

These changes improve maintainability and reduce confusion by standardizing how source code is fetched from GitHub in the package definitions.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508358
base-commit: eef80659773522423c3f9091aad353ddc561fea1
