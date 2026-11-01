From: "sebsgent" <sebsgent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] btcpayserver: 2.4.6 -> 2.4.7
Date: Sun, 01 Nov 2026 21:53:04 +0000
Message-ID: <581965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581965
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to [v2.4.7](https://github.com/btcpayserver/btcpayserver/releases/tag/v2.4.7).

Changelog: https://github.com/btcpayserver/btcpayserver/blob/v2.4.7/Changelog.md

This is a security release: upstream reports 85 fixed findings (1 critical, 13 high, 52 medium, 19 low) and recommends updating, especially for servers shared by multiple merchants.

The release also removes the legacy `/invoices/create` GET and POST routes; use `/stores/{storeId}/invoices/create` instead.

Done with `pkgs/by-name/bt/btcpayserver/update.sh`, which verifies the GPG signature of the tag commit and regenerates `deps.json`. The dependency changes are limited to NBitcoin and `BTCPayServer.Lightning.*` packages.

Both affected attributes, `btcpayserver` and `btcpayserver-altcoins`, were built in the sandbox on x86_64-linux, and `bin/btcpayserver --help` runs on both. `nixpkgs-review` was not run, and there was no runtime test against NBXplorer and PostgreSQL.

Disclosure: Claude Code (Claude Opus 5.5) ran the update script and the build checks, and drafted this description. The commit carries an `Assisted-by:` trailer.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581965
base-commit: 8f3c0d18e29db046ed045e063fd2c55ce8f5160b
