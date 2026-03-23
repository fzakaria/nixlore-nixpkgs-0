From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.bson: fix build with python 3.14; several improvements
Date: Mon, 23 Mar 2026 14:03:33 +0000
Message-ID: <502657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502657
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix build with Python 3.14
  - Upstream PR: https://github.com/py-bson/bson/pull/140
  - Hydra: https://hydra.nixos.org/build/324305930/nixlog/2
  - Tracking: #475732
- Move Python 3.11 compatibility patch to `patches`, maybe a bit cleaner than the search and replace in `postPatch`
  - Upstream PR: https://github.com/py-bson/bson/pull/113
- Fix `meta.license`
  - There are [two](https://github.com/py-bson/bson/blob/4e6b4c206f7204034ef74bff8ae84a95d76d1684/LICENSE) [licenses](https://github.com/py-bson/bson/blob/4e6b4c206f7204034ef74bff8ae84a95d76d1684/LICENSE_APACHE) upstream
- Use `pyproject = true;`
- Use `finalAttrs`
- `propagatedBuildInputs` → `dependencies`

## Things done

- Built on platform:
  - [x] x86_64-linux — `python3{12,13,14}Packages.bson`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/502657
base-commit: fdc7b8f7b30fdbedec91b71ed82f36e1637483ed
