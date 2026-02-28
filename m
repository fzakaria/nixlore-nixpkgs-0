From: "blacksd" <blacksd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kubernetes-helmPlugins.helm-schema: split into helm-schema-losisin and helm-schema-dadav
Date: Sat, 28 Feb 2026 16:35:08 +0000
Message-ID: <495252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495252
X-GitHub-Login: blacksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two unrelated upstream projects share the name "helm-schema":

- [losisin/helm-values-schema-json](https://github.com/losisin/helm-values-schema-json) -- generates `values.schema.json` from values files
- [dadav/helm-schema](https://github.com/dadav/helm-schema) -- generates JSON schemas from Helm chart values files

This PR disambiguates them by suffixing each with the upstream author name,
as discussed in https://discourse.nixos.org/t/duplicate-package-name-for-a-helmplugin/71054

Changes:
- Rename `helm-schema` to `helm-schema-losisin` (the existing package by @applejag)
- Add `helm-schema-dadav` as a new package at version 0.21.2
- Keep `helm-schema` as a backwards-compatible alias to `helm-schema-losisin`

Supersedes #487946 and #467659.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/495252
base-commit: f490651abaa28d4d25812dc4475ec88b99748016
