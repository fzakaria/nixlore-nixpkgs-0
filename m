From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] utils: init genSecretsReplacement
Date: Thu, 26 Mar 2026 21:23:39 +0000
Message-ID: <503858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR creates a new function `genSecretsReplacement`. It's `genJqSecretsReplacement` for any config file format. It achieves that by taking a generator following the `pkgs.formats.*`. This new function can become the underlying function that all other secret generation function uses. Now, `genJqSecretsReplacement` is simply defined in terms of `genSecretsReplacement`.

This made it possible to integrate free form module with secrets in configuration. It doesn't require any specific wiring, just using the functions in the correct location. This is reflected in the manual.

The previous implementation of `genJqSecretsReplacement` could not be salvaged as it was very specific to JSON. Instead, it uses the python [replace-secrets](https://search.nixos.org/packages?channel=25.11&query=replace-secret&show=replace-secret) package which had to be updated to add a `--quote` and `--quote-char` option.

The [previous PR](https://github.com/NixOS/nixpkgs/pull/495933) added regression tests which ensure this function does not break any use case.

---

From https://secretspec.dev/blog/secrets-dont-belong-in-config/

| Where the secret value ends up | Modules | Share |
|--------|--------|--------|
| Merged into a config file at runtime | 110 | 25% |
| Inlined into a config in /nix/store | 42 | 9% |

Potentially 152 modules could benefit from this.

---

Identified downstream modules are - those using `genJqSecretsReplacement`:

| module       | comment |
|--------------|---------|
| filebeat     |no existing test |
| recyclarr    |no existing test |
| artalk       |Fails because `pnpm-9.15.9` is unsafe|
| immich-kiosk |Fails because `pnpm-9.15.9` is unsafe|
| actual       |test succeeds|
| discourse    |test succeeds|
| engelsystem  |test succeeds|
| ente         |test succeeds|
| gitlab       |test succeeds|
| glance       |test succeeds|
| immich       |test succeeds|
| lemmy        |test succeeds|
| netbird      |test succeeds|
| nginx-sso    |test succeeds|
| perses       |test succeeds|
| scrutiny     |test succeeds|
| sing-box     |test succeeds|

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/503858
base-commit: 8e177f20c1dbc6ae9e8a531ec143d814fd0f5f0c
