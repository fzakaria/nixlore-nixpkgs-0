From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] caddy: use only the system CA store
Date: Tue, 20 Oct 2026 20:22:27 +0000
Message-ID: <576534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576534
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caddy imports golang.org/x/crypto/x509roots/fallback in cmd/x509rootsfallback.go. That bundle contains the eMudhra emSign roots, including emSign ECC Root CA - G3. Go uses it when no system roots load, for example in a container without /etc/ssl. It does not get cacert updates.

Remove the import, so that TLS uses only the system CA store. Also do this for caddy.withPlugins, where caddy is in the vendor directory. The file is removed in postConfigure, which goModules does not run, so vendorHash does not change.

Tested on x86_64-linux, plain and with a plugin (`replace-response`):
- The scanner (https://github.com/zimbatm/nix-cacert-scan) finds 117 embedded roots before and none after.
- `caddy reverse-proxy --to https://example.com` with SSL_CERT_FILE and SSL_CERT_DIR pointing to missing paths: the old binaries answer 200 through the fallback bundle; the new binaries answer 502 (`x509: certificate signed by unknown authority`). With the system bundle both answer 200.

Note: the hash in plugins.test.nix is already out of date on master before this change; it is not touched here.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576534
base-commit: 8ac1742772065b5088ac7a9b51714f50e123990b
