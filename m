From: "alch-emi" <alch-emi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] probe-rs-tools: Update only udev rules; 054a0b1 -> 9cc4b7d
Date: Wed, 12 Aug 2026 18:33:29 +0000
Message-ID: <551996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551996
X-GitHub-Login: alch-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

The `probe-rs-tools` depends on two external repos:  The main one for the tool, and a separate one which contains the udev rules.  This change updates (only) the udev rules from commit 054a0b1 to 9cc4b7d.  [You can see the diff of the file here](https://github.com/probe-rs/webpage/compare/054a0b1...9cc4b7d#diff-79684c7189af38a7ef05816c75c36089cdbcfcfdb2c10103ffaf94f3a94d69e7).  Note that only the linked file (`public/files/69-probe-rs.rules`) is pulled into this package.

Additionally, this change moves the fetcher of this file from a `let` into the attributes of the package, making it easier for users to override the udev rules without needing to rewrite the package.

Tagging package maintainers @newAM and @xgroleau

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/551996
base-commit: 41bf50f61cea830c01e68922ba9fb6d8b79392eb
