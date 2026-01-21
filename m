From: "greed42" <greed42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opentelemetry-collector-releases: 0.124.0 -> 0.142.0
Date: Wed, 21 Jan 2026 14:36:53 +0000
Message-ID: <482297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482297
X-GitHub-Login: greed42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, all versions of `pkgs.opentelemetry-collector` and `pkgs.opentelemetry-collector-contrib` past v0.124.0 are still v0.124.0, via the fixed-output derivation hashes. More detail in <https://github.com/NixOS/nixpkgs/issues/480348>.

I'm using lookup tables to force errors when `builder.nix` is updated without a matching update to `releases.nix`. The GitHub source hash is easy to figure out in advance, so that will error at eval time. The ones that depend on it use lib.fakeHash so I could easily grab the new hashes from my test machine.

Change logs:

- <https://github.com/open-telemetry/opentelemetry-collector/blob/v0.142.0/CHANGELOG.md>

- <https://github.com/open-telemetry/opentelemetry-collector-contrib/blob/v0.142.0/CHANGELOG.md>

Note for backporting: There is a panic on startup in opentelemetry-collector-contrib injected in v0.133.0 and fixed in v0.136.0:
<https://github.com/open-telemetry/opentelemetry-collector-contrib/blob/v0.136.0/CHANGELOG.md#-bug-fixes->

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/482297
base-commit: 22b58c89e0a90be792b5ca6c4cc5e3aabc9b0da1
