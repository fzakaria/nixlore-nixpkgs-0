From: "EdgarPost" <EdgarPost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] roon-bridge: 1.8-1125 -> 2.60.1501
Date: Fri, 29 May 2026 08:01:46 +0000
Message-ID: <525472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525472
X-GitHub-Login: EdgarPost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

roon-bridge: 1.8-1125 -> 2.60.1501, add update script

Addresses the concerns raised in #521024, which proposes dropping this package
because the `updates/stable` download URL stopped working and the package was
unmaintained. This PR instead:

- Migrates the download URL from the defunct `updates/stable` path to
  `updates/production` (consistent with roon-server)
- Adopts the same version format as roon-server (e.g. `2.60.1501`)
- Adds an `update.py` script for future updates, fetching hashes for both
  `x86_64-linux` and `aarch64-linux` from the Roon Labs update API and patching
  `package.nix` directly
- Adds me (@EdgarPost) as maintainer

Changelog: https://community.roonlabs.com/c/roon/software-release-notes/18

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525472
base-commit: 24c75e99f2a1196dac0902151fee42cabe9a930d
