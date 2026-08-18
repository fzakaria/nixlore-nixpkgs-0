From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lark-cli: 1.0.58 -> 1.0.88
Date: Tue, 18 Aug 2026 16:16:14 +0000
Message-ID: <553983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553983
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Two commits:

1. **`lark-cli: version metaData fetch derivation name`** — The `metaData` `fetchurl` is a fixed-output derivation whose store path is keyed by `name` + `hash`. Previously its name was the constant `meta_data.json`, so a version bump alone (same stale hash) produced the same store path and Nix would silently reuse the previously fetched/cached `meta_data.json`, even if the content served for the new `client_version` had changed upstream. The derivation now inherits the package version, making the name e.g. `meta_data.json-1.0.88`. Consequently, every version bump forces a fresh fetch, and if `meta_data.json` changed while the pinned hash was not updated, the build fails the `fetchurl` hash check loudly instead of silently building against stale API metadata. This turned out to be immediately useful: the live endpoint's content has already drifted since the package was introduced.

2. **`lark-cli: 1.0.58 -> 1.0.88`** — Version bump with updated `src`/`vendorHash`, and a refreshed `metaData` hash because the content of the live `api_definition` endpoint changed since the package was added (today it is byte-identical for `v1.0.58` and `v1.0.88`, but different from what was pinned at init).

Release notes: https://github.com/larksuite/cli/releases

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`. (`passthru.tests.version`, passing: `lark-cli version v1.0.88`)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (`lark-cli --version`, `lark-cli --help`)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553983
base-commit: b6c2725f1208c66437095d28c5b84e6a173d9e3c
