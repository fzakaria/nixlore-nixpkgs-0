From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nushell: eMudhra fixes
Date: Tue, 20 Oct 2026 19:16:18 +0000
Message-ID: <576512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576512
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two fixes for the eMudhra intermediate compromise:

- `version check` used update-informer's default ureq agent, which trusts only the compiled-in webpki-roots. Patch it to use nushell's own TLS config (`tls_config`), so it uses the system CA store like `http get` already does.
- Bump webpki-roots to 1.0.10 (drops emSign ECC Root CA - G3) and rustls-webpki to 0.103.16 (blocks the eight revoked eMudhra intermediate SPKIs) through a Cargo.lock patch.

Both changes are already merged upstream, after the 0.116.1 release: https://github.com/nushell/nushell/pull/19298 (`version check` uses nushell's own HTTP client and TLS config) and https://github.com/nushell/nushell/pull/19308 (webpki-roots 1.0.10, webpki-root-certs 1.0.10, rustls-webpki 0.103.16). Drop both patches when nushell is updated to a release that contains them.

Tested on x86_64-linux: build with the full `cargo test` check phase, `http get` and `version check` with `SSL_CERT_FILE` set to an unrelated root fail, and with the system bundle they work.

Related to: https://github.com/NixOS/nixpkgs/issues/576485
Related to: https://github.com/NixOS/nixpkgs/issues/576544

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576512
base-commit: 82139be77c4868460084cc6d78a8412590ede8d4
