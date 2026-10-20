From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] php.buildComposerProject2: use cacert for vendored composer/ca-bundle
Date: Tue, 20 Oct 2026 21:45:59 +0000
Message-ID: <576561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576561
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

composer/ca-bundle ships its own `res/cacert.pem` (118 roots, including emSign ECC Root CA - G3). `CaBundle::getSystemCaRootBundlePath()` checks SSL_CERT_FILE, SSL_CERT_DIR, `openssl.cafile`/`capath` and well-known system paths first, and uses the vendored file only when none of them works, for example in a container or a build without cacert. That copy does not get cacert updates.

In the v2 composer install hook, replace every vendored `composer/ca-bundle/res/cacert.pem` with a symlink to the cacert bundle. This covers composer itself and the packages built with `buildComposerProject2` that vendor composer/ca-bundle. The vendor fixed-output hashes do not change.

Not covered: apps that ship a `.phar` (for example wp-cli), packages not built with `buildComposerProject2`, and other vendored bundles such as `rmccue/requests` in n98-magerun2.

Tested on x86_64-linux with `composer show -a monolog/monolog --no-cache`:
- the scanner (https://github.com/zimbatm/nix-cacert-scan) finds the vendored bundle before, and only the cacert bundle through the symlink after;
- with the system store: works; with SSL_CERT_FILE holding one unrelated root: fails with a certificate verify error;
- in bwrap with no /etc/ssl and no SSL_CERT_FILE: before, composer uses its vendored file; after, it uses the cacert bundle.

Related to: https://github.com/NixOS/nixpkgs/issues/576485
Related to: https://github.com/NixOS/nixpkgs/issues/576541

Assisted-by: Claude Code (claude-opus-5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576561
base-commit: 3feec6772992dbc0c8f697b917039de74c1ccfff
