From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buzz-relay: init at 0.1.0-unstable-2026-10-03, nixos/buzz-relay: init module
Date: Thu, 01 Oct 2026 19:56:54 +0000
Message-ID: <569154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569154
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces `buzz-relay` (the WebSocket relay server daemon, administration CLI `buzz-admin`, and pairing relay `buzz-pair-relay` for [Block's Buzz](https://github.com/block/buzz) workspace) along with its native NixOS service module (`services.buzz-relay`) and automated NixOS VM integration test (`nixosTests.buzz-relay`).

This complements `buzz-cli` (added in #338902 / #559980 by @sebfried), `buzz-desktop` (#569165), `git-credential-nostr` (#569173), and `git-sign-nostr` (#569176).

### Upstream Integration & Verification:
- In-tree `flake.nix` and contributor devshell submitted upstream in [block/buzz#8047](https://github.com/block/buzz/pull/8047) (addressing community RFC [block/buzz#2516](https://github.com/block/buzz/issues/2516)).
- All 26 feature subsystems across the Buzz platform have been verified end-to-end on Linux/NixOS against this relay implementation.

### Features & Packaging Details:
- RFC 140 `by-name` layout: `pkgs/by-name/bu/buzz-relay/package.nix`.
- Formatted with RFC 166 style (`nixfmt`).
- Linters checked: `deadnix` and `statix` pass with 0 warnings.
- Binaries built: `buzz-relay`, `buzz-admin`, `buzz-pair-relay`.
- `buzz-relay` is wrapped with `git` in `PATH` (required by upstream for git conformance probe).
- Reproducible build: remapped build top paths via `preBuild`.
- Added maintainer `kleinbem` to `maintainers/maintainer-list.nix` in alphabetical order.

### NixOS Module (`services.buzz-relay`) & Integration Test:
- Defined in `nixos/modules/services/networking/buzz-relay.nix` and registered in `nixos/modules/module-list.nix`.
- Automated VM integration test in `nixos/tests/buzz-relay.nix` and registered in `nixos/tests/all-tests.nix`.
- Exposes options for declarative configuration: `relayUrl`, `port`, `listenAddress`, `environmentFile`, `autoMigrate`, `gitConformanceProbe`, `database`, `redis`, `dataDir`, `openFirewall`.
- Integrated optional automated local PostgreSQL database setup (`database.createLocally = true`) via Unix domain socket peer authentication, and local Redis setup (`redis.createLocally = true`).
- Optional S3 storage and Typesense search integration options.
- Hardened systemd unit configuration (`ProtectSystem = "strict"`, `PrivateTmp = true`, `PrivateDevices = true`, `StateDirectory = "buzz-relay"`, etc.).

### Tested:
- Built on `x86_64-linux` (`nix-build -A buzz-relay` succeeded with exit code 0).
- Passed full automated NixOS VM test suite (`nix-build -A nixosTests.buzz-relay` succeeded with exit code 0):
  - Verified systemd unit startup for PostgreSQL, Redis, and `buzz-relay`.
  - Verified automatic schema migrations at startup.
  - Verified NIP-11 information document discovery HTTP response with `supported_nips`.
  - Verified `buzz-admin generate-key` keypair generation CLI.
- Tested `buzz-admin migrate` (verified database schema migration against PostgreSQL).
- Tested `buzz-relay` live daemon on localhost (verified NIP-11 discovery HTTP 200, Prometheus metrics on port 9102).
- Tested end-to-end integration with `buzz-cli`: connected via WebSocket, created a channel, published kind:9 message events, and retrieved messages.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files in `./result/bin/` (`buzz-relay`, `buzz-admin`, `buzz-pair-relay`).
  - [x] Tested NixOS module evaluation and systemd unit generation.
  - [x] Tested NixOS integration test (`nixosTests.buzz-relay`).
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Cc @sebfried

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569154
base-commit: d8f558516b1b058ec40ca36397766d7a84780028
