From: "MikaelSiidorow" <MikaelSiidorow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] azure-cli: pin azure-mgmt-resource-deployments to 1.0.0b1
Date: Thu, 05 Nov 2026 10:40:26 +0000
Message-ID: <583568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583568
X-GitHub-Login: MikaelSiidorow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

azure-cli 2.91.0 requires `azure-mgmt-resource-deployments==1.0.0b1`, but `azure-mgmt-resource-all` picks up 2.0.0 from the Python package set since #563463. With 2.0.0, `az deployment sub create` and `az deployment sub validate` fail on any template:
```
ERROR: {"code": "InvalidRequestContent", "message": "The request content was invalid and could not be deserialized: 'After parsing a value an unexpected character was encountered: $. Path 'location', line 1, position 102.'."}
```
`az deployment sub what-if` still works. This pins 1.0.0b1 in azure-cli's `packageOverrides`, like `azure-batch` and `azure-mgmt-containerinstance`, so other users of `python3Packages.azure-mgmt-resource-deployments` keep 2.0.0.

To reproduce, run `az deployment sub validate --location germanywestcentral --template-file empty.bicep` with a template that only sets `targetScope = 'subscription'`. With the same pin applied as an overlay, it returns `Succeeded`.

Drafted with Claude Code (claude-opus-5-5) and reviewed by me. The commit has an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583568
base-commit: b991528708734c99032606f915c273560b60794c
