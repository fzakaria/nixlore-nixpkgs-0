From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ustream-{ssl,ssl-mbedtls}: migrate to by-name, move custom args to package file, use strictDeps and structuredAttrs
Date: Fri, 10 Jul 2026 00:12:20 +0000
Message-ID: <540149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540149
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging for `ustream-ssl` to improve maintainability and flexibility. The main changes involve moving and restructuring the package definitions to support multiple SSL implementations more cleanly.

**Package structure and flexibility improvements:**

* Moved the `ustream-ssl` package definition from `pkgs/development/libraries/ustream-ssl/default.nix` to `pkgs/by-name/us/ustream-ssl/package.nix`, and updated its interface to accept an optional `ssl_implementation` argument (defaulting to `openssl`). (`[pkgs/by-name/us/ustream-ssl/package.nixL8-R9](diffhunk://#diff-6e40b19a7cbe19ce866facf80c6b1b24b4c283c9e406badc03fba944a8e0f792L8-R9)`)
* Added `strictDeps` and `__structuredAttrs` to the `ustream-ssl` derivation for better dependency management and attribute handling. (`[pkgs/by-name/us/ustream-ssl/package.nixR22-R24](diffhunk://#diff-6e40b19a7cbe19ce866facf80c6b1b24b4c283c9e406badc03fba944a8e0f792R22-R24)`)
* Added a new package definition `ustream-ssl-mbedtls` in `pkgs/by-name/us/ustream-ssl-mbedtls/package.nix` that overrides the SSL implementation to use `mbedtls`. (`[pkgs/by-name/us/ustream-ssl-mbedtls/package.nixR1-R8](diffhunk://#diff-d000e287aae9d0247fe0e181c3275dedec8d4d9b292bb12e95c3b1b1333cf47fR1-R8)`)

**Cleanup and centralization:**

* Removed the old `ustream-ssl` and `ustream-ssl-mbedtls` package definitions from `pkgs/top-level/all-packages.nix` to centralize package instantiation. (`[pkgs/top-level/all-packages.nixL5551-L5556](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L5551-L5556)`)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/540149
base-commit: 7986d9bfc0f7ea87b50f7c47368275eca6d8cae8
