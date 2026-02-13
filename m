From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fedimint: 0.7.1 -> 0.13.0
Date: Fri, 13 Feb 2026 05:06:17 +0000
Message-ID: <490008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490008
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Summary

Update Fedimint from 0.7.1 to the 0.13.0 release. The package now builds the exact v0.13.0 tag, and the NixOS module supports current Bitcoin backends, metrics, Iroh networking, and guardian authentication without placing configured passwords in generated units.

### Details

The NixOS module preserves upgrade reachability for both persisted TCP and Iroh federations because the active transport cannot be inferred from the DKG-only setting. It adds the forward-only transitional Iroh 1.0 client endpoint with opt-in firewall exposure, emits the Iroh DKG choice explicitly, and loads guardian API/UI passwords from runtime files through systemd credentials.

Upgrades from the previous Nixpkgs 0.7.1 package should first move through Fedimint 0.10.1, then to 0.13.0; operators must not pass through 0.11.0 or 0.11.1. Iroh guardian upgrades require coordination across a wire-incompatible P2P boundary. Fedimint 0.12 also stops encrypting newly written guardian configuration files, so operators must protect data-directory and backup access. Gateway operators should upgrade promptly because 0.12.1 fixes security issues in Lightning payment handling.

### Automation disclosure

This contribution and pull request update were prepared with Tau using GPT-5.6-sol and GPT-6.2-sol. The commit contains the required `Assisted-by:` trailer, and a separate Tau reviewer reviewed the implementation and documentation.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/490008
base-commit: 161ed15e8fc4d25375000c6090766f0d3fbc8812
