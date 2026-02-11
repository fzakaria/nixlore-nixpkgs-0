From: "mbarneyjr" <mbarneyjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] aws-cloudformation-languageserver: init at 1.12.0
Date: Wed, 11 Feb 2026 03:59:01 +0000
Message-ID: <489310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489310
X-GitHub-Login: mbarneyjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This inits [aws-cloudformation-languageserver](https://github.com/aws-cloudformation/cloudformation-languageserver) at version 1.4.0 (latest as of creating this PR).

The AWS CloudFormation LanguageServer is an LSP server that works on CloudFormation files. I've been using this (packaged almost identically) in my personal Neovim configuration successfully.

Other notes:
- The actual [INSTALLATION.md](https://github.com/aws-cloudformation/cloudformation-languageserver/blob/main/INSTALLATION.md) guide recommends unzipping the release archive and running `node /path/to/install-location/cfn-lsp-server-standalone.js --stdio`. This derivation uses `makeWrapper` to use node from `nixpkgs` to run the `cfn-lsp-server-standalone.js` file.
- There is an `update.sh` script to update the `sources.json` that the `package.nix` uses to pass the hashes into `fetchzip` and version to `mkDerivation`, etc. I've pointed `passthru.updateScript` to it too.

This is my first new package contribution, if I'm missing anything I'm more than happy to receive any feedback!

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/489310
base-commit: 369d6f121b0f82da2c92286df0e981e965cb3bff
