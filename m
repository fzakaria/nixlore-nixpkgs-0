From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] keycloak.plugins: unbreak maven 3.9.16 builds, modernize, add MFA authenticators
Date: Tue, 14 Jul 2026 09:38:40 +0000
Message-ID: <541744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541744
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes the build of the Keycloak plugins broken by the `maven` 3.9.12 -> 3.9.16 bump (mentioned [here](https://github.com/NixOS/nixpkgs/pull/540099#pullrequestreview-4690652035))
  - Exposes `keycloak.plugins` as a top-level `recurseIntoAttrs` set (c.f. `matrix-synapse-plugins`, `netboxPlugins`, `poetryPlugins`) so the plugins are tracked by CI. Previously they only lived under `keycloak.passthru.plugins`, so the maven 3.9.16 dependency bump broke their `mvnHash` without any CI failure.
- netzbegruenung MFA plugins 26.4.10 -> 26.6.5, `keycloak-magic-link` 0.52 -> 0.74, `keycloak-orgs` 0.126 -> 0.168
  - Also adds the remaining two netzbegruenung MFA modules and uses a shared helper for them
- Drops `x86_64-darwin` from the per-system hashes
- `finalAttrs`, `strictDeps`, `__structuredAttrs`, `meta.changelog`, `nix-update-script`

See also (unrelated):
- https://github.com/NixOS/nixpkgs/pull/541722
- https://github.com/NixOS/nixpkgs/pull/541716
- https://github.com/NixOS/nixpkgs/pull/541731

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/541744
base-commit: aba61de553f351e54101961120183c5d2040b5b9
