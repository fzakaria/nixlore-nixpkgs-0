From: "shuuri-labs" <shuuri-labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_nixos/netbird:_add_client_options_for_DNS,_routing,?= =?utf-8?q?_SSH,_rosenpass_an=E2=80=A6?=
Date: Fri, 06 Feb 2026 13:48:56 +0000
Message-ID: <487627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487627
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…d connection

## Motivation

The NetBird client module currently requires users to manually set NB_* environment variables via the environment option to configure features like DNS, routing, SSH, Rosenpass, and self-hosted server URLs. However, environment uses NixOS module merging, which rejects conflicts with module-computed keys (like NB_STATE_DIR), making it awkward to use as an escape hatch.

Rather than adding individual typed options for every upstream setting  (which RFC 0042 recommends against) this adds a proper extraEnvironment escape hatch and documents how to use it alongside the existing config option.

## Changes

- extraEnvironment option: New attrsOf str option that merges with computed environment variables using //, so user values cleanly override module defaults. This is the RFC 0042 "structural escape hatch" pattern.
- Documentation rewrite (netbird.md): Replaces the minimal docs with categorized examples showing how to configure DNS, routing, firewall, Rosenpass, SSH, connection behavior, hostname/debug, and self-hosted deployments using extraEnvironment and config. Links to the upstream env var reference.
- Redirects (redirects.json): Adds entries for the new documentation sections.
- Tests (nixos/tests/netbird.nix): Adds test clients exercising both escape hatches - envtest verifies NB_* vars from extraEnvironment appear in the systemd service environment, configtest verifies config values appear in config.d/50-nixos.json.
- Hardened option description: Updates the rosenpass cross-reference to point at extraEnvironment instead of a non-existent typed option.

## How to test
```bash
nix build .#checks.x86_64-linux.nixosTests.netbird -L
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/487627
base-commit: f61d57aa3f2f71308169bf4077e87ff6e77e9cfc
