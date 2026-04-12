From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] noto-fonts-cjk-{sans,serif}-static noto-fonts-lgc-plus: migrate to by-name
Date: Sun, 12 Apr 2026 21:44:41 +0000
Message-ID: <509389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509389
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of several Noto font variants to improve maintainability and consistency. The main changes involve moving the configuration for the static and LGC-plus variants of Noto fonts into their own dedicated package files, rather than inlining their definitions in the top-level package list.

Font packaging refactor:

* Moved the static variant configuration for `noto-fonts-cjk-sans` into its own package file (`pkgs/by-name/no/noto-fonts-cjk-sans-static/package.nix`), using the `.override` method to set `static = true`.
* Moved the static variant configuration for `noto-fonts-cjk-serif` into its own package file (`pkgs/by-name/no/noto-fonts-cjk-serif-static/package.nix`), using the `.override` method to set `static = true`.
* Moved the LGC-plus variant configuration for `noto-fonts` into its own package file (`pkgs/by-name/no/noto-fonts-lgc-plus/package.nix`), specifying the appropriate variants and a long description.

Top-level package list cleanup:

* Removed the inlined definitions for `noto-fonts-cjk-sans-static`, `noto-fonts-cjk-serif-static`, and `noto-fonts-lgc-plus` from `pkgs/top-level/all-packages.nix`, as these are now handled by the new dedicated package files.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/509389
base-commit: 4eb3c802539f72fe7538cb049c65ae2cb27a45e6
